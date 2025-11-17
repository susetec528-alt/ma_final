import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> item;
  const ProductDetailScreen({super.key, required this.item});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  // fake variants using the same image with different labels (replace with your own)
  late final List<Map<String, String>> variants = [
    {"label": "Vampire Red", "image": widget.item["image"] as String},
    {"label": "Peach", "image": "assets/images/2.jpg"},
    {"label": "Red Door", "image": "assets/images/3.jpg"},
    {"label": "Cherry Bloom", "image": "assets/images/4.jpg"},
    {"label": "Coral", "image": "assets/images/1.jpg"},
  ];

  int selectedVariant = 0;

  @override
  Widget build(BuildContext context) {
    final String name = widget.item["name"];
    final num price = widget.item["price"];
    final String? discountText = widget.item["discount"]; // e.g. "15% OFF"
    final num? originalPrice = _originalPriceFromDiscount(price, discountText);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F3EE),
      body: SafeArea(
        child: Column(
          children: [
            // ─────────── Top bar ───────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _roundIcon(
                    icon: CupertinoIcons.back,
                    onTap: () => Navigator.pop(context),
                  ),
                  Row(
                    children: [
                      _roundIcon(icon: CupertinoIcons.search, onTap: () {}),
                      const SizedBox(width: 10),
                      _roundIcon(icon: CupertinoIcons.cart, onTap: () {}),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                children: [
                  // ─────────── Product image card ───────────
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: AspectRatio(
                              aspectRatio: 1.1,
                              child: Image.asset(
                                variants[selectedVariant]["image"]!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 16,
                          bottom: 16,
                          child: _roundIcon(
                            icon: CupertinoIcons.heart,
                            onTap: () {},
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ─────────── Variant selector ───────────
                  Text(
                    'Product variant',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 82,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: variants.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final bool isSelected = index == selectedVariant;
                        return GestureDetector(
                          onTap: () => setState(() => selectedVariant = index),
                          child: Container(
                            width: 72,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color:
                                    isSelected ? const Color(0xFFFF8C3A) : Colors.transparent,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      variants[index]["image"]!,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  variants[index]["label"]!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: isSelected
                                        ? const Color(0xFFFF8C3A)
                                        : Colors.black87,
                                    fontWeight:
                                        isSelected ? FontWeight.w600 : FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ─────────── Title & price ───────────
                  Text(
                    name,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "\$${price.toStringAsFixed(2)}",
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 10),
                      if (discountText != null)
                        Container(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF8C3A),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            discountText,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      const SizedBox(width: 8),
                      if (originalPrice != null)
                        Text(
                          "\$${originalPrice.toStringAsFixed(0)}",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.black45,
                            decoration: TextDecoration.lineThrough,
                            decorationThickness: 2,
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // ─────────── Description ───────────
                  Text(
                    "$name VELVET is an innovative lipstick that blends in just one product a glamorous matte finish with hydration for comfortable wear.",
                    style: GoogleFonts.poppins(
                      fontSize: 13.5,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            // ─────────── Bottom buttons ───────────
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                color: const Color(0xFFF9F3EE),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: const BorderSide(color: Color(0xFFFF8C3A)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          "Try-on",
                          style: GoogleFonts.poppins(
                            color: const Color(0xFFFF8C3A),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF8C3A),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          "Add to Cart",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roundIcon({required IconData icon, VoidCallback? onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(icon, size: 20, color: Colors.black87),
      ),
    );
  }

  // Parse "15% OFF" → compute approximate original price (rounded)
  num? _originalPriceFromDiscount(num price, String? discountText) {
    if (discountText == null) return null;
    final match = RegExp(r'(\d+)\s*%').firstMatch(discountText);
    if (match == null) return null;
    final pct = num.tryParse(match.group(1)!);
    if (pct == null || pct <= 0 || pct >= 90) return null; // guardrails
    final original = price / (1 - (pct / 100));
    return original;
  }
}