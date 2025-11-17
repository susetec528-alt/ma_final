import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/product_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedCategory = 0; // index in the visible chips

  // Demo categories & products used only as fallback if API has nothing
  final List<String> demoCategories = const [
    "Lip Stick",
    "Lip Tint",
    "Eyes Shadow",
    "Mascara",
    "Foundation"
  ];

  final List<Map<String, dynamic>> demoProducts = const [
    {
      "name": "Doir Lipstick Red",
      "price": 239.00,
      "discount": null,
      "image": "assets/images/1.jpg"
    },
    {
      "name": "CHANEL Rouge Allure",
      "price": 75.65,
      "discount": "15% OFF",
      "image": "assets/images/2.jpg"
    },
    {
      "name": "Mac Retro Matte",
      "price": 52.99,
      "discount": null,
      "image": "assets/images/3.jpg"
    },
    {
      "name": "Maybelline SuperStay",
      "price": 34.20,
      "discount": "10% OFF",
      "image": "assets/images/4.jpg"
    },
    {
      "name": "NARS Velvet Matte Lip Pencil",
      "price": 45.99,
      "discount": null,
      "image": "assets/images/12.jpg"
    },
    {
      "name": "Revlon Ultra HD Matte Lip Color",
      "price": 32.50,
      "discount": "20% OFF",
      "image": "assets/images/7.jpg"
    },
    {
      "name": "Fenty Beauty Gloss Bomb",
      "price": 28.00,
      "discount": null,
      "image": "assets/images/8.jpg"
    },
    {
      "name": "Huda Beauty Power Bullet Matte",
      "price": 49.90,
      "discount": "10% OFF",
      "image": "assets/images/9.jpg"
    },
    {
      "name": "L'Oreal Paris Color Riche",
      "price": 19.99,
      "discount": null,
      "image": "assets/images/10.jpg"
    },
    {
      "name": "NYX Soft Matte Lip Cream",
      "price": 12.75,
      "discount": "5% OFF",
      "image": "assets/images/11.jpg"
    },
  ];

  @override
  void initState() {
    super.initState();

    // Call the API once when the screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final pp = context.read<ProductProvider>();
      pp.loadCategories();
      pp.loadProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final pp = context.watch<ProductProvider>();

    final apiCategories = pp.categories;
    final apiProducts = pp.products;
    final isLoading = pp.loading;

    // If we have categories from API, build:
    //   ["All", category1, category2, ...]
    final bool hasApiCategories = apiCategories.isNotEmpty;
    final List<String> visibleCategories = hasApiCategories
        ? [
            'All',
            ...apiCategories.map((c) => c.name).toList(),
          ]
        : demoCategories;

    final bool useApiProducts = apiProducts.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF9F3EE), // warm off-white bg
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ─────────── Search + icons ───────────
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: TextField(
                      onChanged: (value) {
                        // search on backend, keep current selected category
                        final catId = pp.selectedCategoryId;
                        pp.loadProducts(
                          categoryId: catId,
                          search: value.isEmpty ? null : value,
                        );
                      },
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          CupertinoIcons.search,
                          size: 20,
                          color: Colors.black54,
                        ),
                        hintText: 'Search',
                        hintStyle: GoogleFonts.poppins(
                          color: Colors.black45,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                _RoundIconButton(
                  icon: CupertinoIcons.bell,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Notifications tapped')),
                    );
                  },
                ),
                const SizedBox(width: 12),
                _RoundIconButton(
                  icon: CupertinoIcons.bag,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Cart tapped')),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ─────────── Banner ───────────
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0E0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "PRODUCT\nTRY-ON WITH AR",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('AR Try-On coming soon')),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF8C3A),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: const Text("Try Now!"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      "assets/images/5.jpg",
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ─────────── Categories ───────────
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: visibleCategories.length,
                itemBuilder: (context, index) {
                  final isSelected = index == selectedCategory;
                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedCategory = index);

                      if (hasApiCategories) {
                        if (index == 0) {
                          // All
                          pp.selectCategory(null);
                          pp.loadProducts();
                        } else {
                          final cat = apiCategories[index - 1];
                          pp.selectCategory(cat.id);
                          pp.loadProducts(categoryId: cat.id);
                        }
                      }
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          right: index == visibleCategories.length - 1 ? 0 : 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color:
                            isSelected ? const Color(0xFFFF8C3A) : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        visibleCategories[index],
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // ─────────── Product grid ───────────
            if (isLoading)
              const Center(child: CircularProgressIndicator())
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount:
                    useApiProducts ? apiProducts.length : demoProducts.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (context, index) {
                  if (useApiProducts) {
                    return _ApiProductCard(product: apiProducts[index]);
                  } else {
                    return _ProductCard(item: demoProducts[index]);
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}

// ─────────── Reusable widgets ───────────

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  const _RoundIconButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22.5),
      onTap: onTap,
      child: Container(
        height: 45,
        width: 45,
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
        child: Icon(icon, size: 22, color: Colors.black87),
      ),
    );
  }
}

// Fallback card using local demo data (assets)
class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> item;
  const _ProductCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Selected ${item["name"]}')),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // image + discount + heart
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    item["image"],
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                if (item["discount"] != null)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF8C3A),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item["discount"],
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        CupertinoIcons.heart,
                        color: Colors.black45,
                        size: 18,
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text('Added ${item["name"]} to favorites')),
                        );
                      },
                      splashRadius: 18,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["name"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "\$${(item["price"] as num).toStringAsFixed(2)}",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Card using real Product model from API
class _ApiProductCard extends StatelessWidget {
  final Product product;
  const _ApiProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;
    if (product.imageUrl != null &&
        product.imageUrl!.isNotEmpty &&
        (product.imageUrl!.startsWith('http') ||
            product.imageUrl!.startsWith('https'))) {
      imageWidget = Image.network(
        product.imageUrl!,
        height: 150,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    } else {
      imageWidget = Container(
        height: 150,
        width: double.infinity,
        color: const Color(0xFFF3E5E5),
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported),
      );
    }

    final discount = product.discountPercent;

    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Selected ${product.name}')),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                  child: imageWidget,
                ),
                // ignore: unnecessary_null_comparison
                if (discount != null)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF8C3A),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${discount.toStringAsFixed(0)}% OFF',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        CupertinoIcons.heart,
                        color: Colors.black45,
                        size: 18,
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                                  Text('Added ${product.name} to favorites')),
                        );
                      },
                      splashRadius: 18,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}