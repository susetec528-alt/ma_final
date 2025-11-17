<?php

namespace App\Http\Controllers;

use App\Models\Product;

class ProductController extends Controller
{
    public function index()
    {
        // /api/categories
        return Product::withCount('products')->get();
    }
}
