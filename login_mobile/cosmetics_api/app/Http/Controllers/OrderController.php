<?php

namespace App\Http\Controllers;

use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Product;
use App\Models\UserNotification;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class OrderController extends Controller
{
    public function index(Request $request)
    {
        return $request->user()
            ->orders()
            ->with('items.product')
            ->orderBy('created_at', 'desc')
            ->get();
    }

    public function show(Order $order)
    {
        $this->authorizeOrder($order);

        return $order->load('items.product');
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'items'               => 'required|array|min:1',
            'items.*.product_id'  => 'required|integer|exists:products,id',
            'items.*.quantity'    => 'required|integer|min:1',
        ]);

        $user = $request->user();

        return DB::transaction(function () use ($data, $user) {
            $order = Order::create([
                'user_id'      => $user->id,
                'status'       => 'paid',
                'total_amount' => 0,
            ]);

            $total = 0;

            foreach ($data['items'] as $item) {
                $product = Product::findOrFail($item['product_id']);
                $qty     = (int) $item['quantity'];
                $price   = $product->price;
                $sub     = $qty * $price;

                OrderItem::create([
                    'order_id'   => $order->id,
                    'product_id' => $product->id,
                    'quantity'   => $qty,
                    'unit_price' => $price,
                    'subtotal'   => $sub,
                ]);

                $total += $sub;
            }

            $order->update(['total_amount' => $total]);

            UserNotification::create([
                'user_id' => $user->id,
                'title'   => 'Order created',
                'body'    => "Your order #ORD-{$order->id} has been placed.",
            ]);

            return $order->load('items.product');
        });
    }

    private function authorizeOrder(Order $order)
    {
        if (auth()->id() !== $order->user_id) {
            abort(403);
        }
    }
}