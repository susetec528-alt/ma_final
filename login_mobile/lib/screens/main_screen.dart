import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login_mobile/screens/home_screen.dart';



/// 🎨 App Theme Colors
class AppTheme {
  static const Color pink = Color(0xFFFF8EA1);
  static const Color orange = Color(0xFFFF8C3A); // accent used in Home
  static const Color bg = Color(0xFFF9F3EE);
  static const Color card = Colors.white;
}

//
// ─────────────────────────── TRANSACTIONS (designed) ───────────────────────────
//
class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});
  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  final List<Map<String, dynamic>> _orders = [
    {
      "id": "#ORD-20251103-001",
      "date": DateTime(2025, 11, 3, 10, 15),
      "status": "Paid",
      "items": 2,
      "total": 75.65,
      "thumb": "assets/images/2.jpg"
    },
    {
      "id": "#ORD-20251101-144",
      "date": DateTime(2025, 11, 1, 18, 40),
      "status": "Shipped",
      "items": 1,
      "total": 239.00,
      "thumb": "assets/images/1.jpg"
    },
    {
      "id": "#ORD-20251028-072",
      "date": DateTime(2025, 10, 28, 9, 5),
      "status": "Completed",
      "items": 3,
      "total": 112.30,
      "thumb": "assets/images/4.jpg"
    },
  ];

  final _tabs = const ["All", "Pending", "Paid", "Shipped", "Completed", "Refunded"];
  int _tabIndex = 0;
  String _query = "";

  @override
  Widget build(BuildContext context) {
    final filtered = _orders.where((o) {
      final okTab = _tabs[_tabIndex] == "All" ? true : o["status"] == _tabs[_tabIndex];
      final okQuery = _query.isEmpty
          ? true
          : (o["id"] as String).toLowerCase().contains(_query.toLowerCase());
      return okTab && okQuery;
    }).toList();

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.orange,
        centerTitle: true,
        elevation: 0.5,
        title: const Text("Transactions"),
      ),
      body: Column(
        children: [
          // 🔍 Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  hintText: "Search order ID…",
                  hintStyle: GoogleFonts.poppins(color: Colors.black45, fontSize: 14),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                ),
              ),
            ),
          ),

          // 🏷️ Status Chips
          SizedBox(
            height: 38,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _tabs.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final selected = i == _tabIndex;
                return GestureDetector(
                  onTap: () => setState(() => _tabIndex = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected ? AppTheme.orange : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.06),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        )
                      ],
                    ),
                    child: Text(
                      _tabs[i],
                      style: GoogleFonts.poppins(
                        color: selected ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // 🧾 Order List or Empty
          Expanded(
            child: filtered.isEmpty
                ? const _EmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) => _OrderCard(map: filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.receipt_long, size: 64, color: Colors.black26),
        const SizedBox(height: 12),
        Text("No transactions yet!",
            style: GoogleFonts.poppins(fontSize: 16, color: Colors.black54)),
        const SizedBox(height: 6),
        Text("Orders will show here after you checkout.",
            style: GoogleFonts.poppins(color: Colors.black45, fontSize: 13)),
      ]),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Map<String, dynamic> map;
  const _OrderCard({required this.map});

  Color _statusColor(String s) {
    switch (s) {
      case "Pending":
        return Colors.orange;
      case "Paid":
        return Colors.blueAccent;
      case "Shipped":
        return Colors.deepPurple;
      case "Completed":
        return Colors.green;
      case "Refunded":
        return Colors.redAccent;
      default:
        return Colors.grey;
    }
  }

  String _dateFmt(DateTime d) {
    const months = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
    final h = d.hour.toString().padLeft(2,'0');
    final m = d.minute.toString().padLeft(2,'0');
    return "${months[d.month-1]} ${d.day}, ${d.year} • $h:$m";
  }

  @override
  Widget build(BuildContext context) {
    final clr = _statusColor(map["status"]);
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(map["thumb"], width: 56, height: 56, fit: BoxFit.cover),
            ),
            title: Text(map["id"], style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: clr.withOpacity(.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(map["status"],
                        style: GoogleFonts.poppins(fontSize: 11, color: clr, fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(width: 8),
                  Text(_dateFmt(map["date"]),
                      style: GoogleFonts.poppins(color: Colors.black54, fontSize: 12)),
                ],
              ),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("\$${(map["total"] as num).toStringAsFixed(2)}",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text("${map["items"]} item${map["items"] == 1 ? '' : 's'}",
                    style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
          const Divider(height: 0),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: Row(
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.picture_as_pdf, size: 18),
                  label: const Text("Invoice"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.orange,
                    side: const BorderSide(color: AppTheme.orange),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    child: const Text("View details"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//
// ─────────────────────────── FEEDS (designed) ───────────────────────────
//
class FeedsScreen extends StatelessWidget {
  const FeedsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = [
      {"title": "Top 5 matte lipsticks for long wear", "image": "assets/images/3.jpg", "time": "2h"},
      {"title": "How to choose foundation shade", "image": "assets/images/12.jpg", "time": "Yesterday"},
      {"title": "Gloss vs. Matte — when to use each", "image": "assets/images/8.jpg", "time": "2 days ago"},
    ];

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.orange,
        centerTitle: true,
        elevation: 0.5,
        title: const Text("Feeds"),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        itemCount: posts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, i) {
          final p = posts[i];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                  child: Image.asset(p["image"]!, height: 170, width: double.infinity, fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p["title"]!, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(p["time"]!, style: GoogleFonts.poppins(color: Colors.black54, fontSize: 12)),
                          const Spacer(),
                          IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
                          IconButton(onPressed: () {}, icon: const Icon(Icons.chat_bubble_outline)),
                          IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

//
// ─────────────────────────── FAVORITES (designed) ───────────────────────────
//
class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favs = [
      {"name": "CHANEL Rouge Allure", "price": 75.65, "image": "assets/images/2.jpg"},
      {"name": "Doir Lipstick Red", "price": 239.00, "image": "assets/images/1.jpg"},
      {"name": "Maybelline SuperStay", "price": 34.20, "image": "assets/images/4.jpg"},
      {"name": "Huda Beauty Power Bullet", "price": 49.90, "image": "assets/images/9.jpg"},
    ];

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.orange,
        centerTitle: true,
        elevation: 0.5,
        title: const Text("Favorites"),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: GridView.builder(
          itemCount: favs.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 14, childAspectRatio: .68),
          itemBuilder: (_, i) => _FavCard(item: favs[i]),
        ),
      ),
    );
  }
}

class _FavCard extends StatelessWidget {
  final Map<String, dynamic> item;
  const _FavCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(item["image"], height: 150, width: double.infinity, fit: BoxFit.cover),
            ),
            Positioned(
              top: 8, right: 8,
              child: Container(
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(CupertinoIcons.heart_fill, size: 18, color: Colors.redAccent),
                ),
              ),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(item["name"], maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 13)),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text("\$${(item["price"] as num).toStringAsFixed(2)}",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  const Spacer(),
                  TextButton(
                    style: TextButton.styleFrom(foregroundColor: AppTheme.orange),
                    onPressed: () {}, child: const Text("Add to cart"),
                  ),
                ],
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

//
// ─────────────────────────── PROFILE (designed + Create Account wiring) ───────────────────────────
//
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.orange,
        centerTitle: true,
        elevation: 0.5,
        title: const Text("Profile"),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          // Header card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: const Color(0xFFFFE9D6),
                  child: Text("GU", // Guest User initials
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w700, color: AppTheme.orange)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text("Guest User", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    Text("Not signed in", style: GoogleFonts.poppins(color: Colors.black54, fontSize: 12)),
                  ]),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen()));
                  },
                  style: TextButton.styleFrom(foregroundColor: AppTheme.orange),
                  child: const Text("Create"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Stats
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Row(
              children: const [
                _StatTile(label: "Orders", value: "0"),
                _DividerV(),
                _StatTile(label: "Wishlist", value: "0"),
                _DividerV(),
                _StatTile(label: "Coupons", value: "0"),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Menu
          _MenuTile(icon: Icons.receipt_long, title: "My Orders", onTap: () {}),
          _MenuTile(icon: Icons.location_on_outlined, title: "Shipping Addresses", onTap: () {}),
          _MenuTile(icon: Icons.credit_card, title: "Payment Methods", onTap: () {}),
          _MenuTile(icon: Icons.settings_outlined, title: "Settings", onTap: () {}),
          _MenuTile(icon: Icons.help_outline, title: "Help & Support", onTap: () {}),
          _MenuTile(icon: Icons.privacy_tip_outlined, title: "Privacy Policy", onTap: () {}),
          const SizedBox(height: 16),

          // Big CTA
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              child: const Text("Create Account"),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text("Already have an account? Log in (coming soon)",
                style: GoogleFonts.poppins(color: Colors.black54, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label, value;
  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 18)),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}

class _DividerV extends StatelessWidget {
  const _DividerV();
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 36, color: Colors.black12);
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;
  const _MenuTile({required this.icon, required this.title, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: ListTile(
        leading: Icon(icon, color: color ?? AppTheme.orange),
        title: Text(title, style: GoogleFonts.poppins()),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

//
// ─────────────────────────── MAIN SCREEN (bottom nav) ───────────────────────────
//
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    TransactionScreen(),
    FeedsScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (value) => setState(() => currentIndex = value),
        backgroundColor: Colors.white,
        selectedItemColor: AppTheme.orange,
        unselectedItemColor: Colors.black54,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.shopping_cart), activeIcon: Icon(CupertinoIcons.cart_fill), label: 'Transaction'),
          BottomNavigationBarItem(icon: Icon(Icons.rss_feed_outlined), activeIcon: Icon(Icons.rss_feed), label: 'Feeds'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.heart), activeIcon: Icon(CupertinoIcons.heart_fill), label: 'Favorite'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.person), activeIcon: Icon(CupertinoIcons.person_fill), label: 'Profile'),
        ],
      ),
    );
  }
}

/// ─────────────────────────── SIGN UP SCREEN (Create Account) ───────────────────────────
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscure = true;
  String _email = "", _password = "", _name = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.orange,
        elevation: 0.5,
        title: const Text("Create Account"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Welcome!",
                  style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.black87)),
              const SizedBox(height: 6),
              Text("Join our beauty community today.",
                  style: GoogleFonts.poppins(color: Colors.black54, fontSize: 14)),
              const SizedBox(height: 24),

              // Full name
              TextFormField(
                decoration: _decoration(label: "Full Name", icon: Icons.person_outline),
                validator: (v) => v == null || v.trim().isEmpty ? "Please enter your name" : null,
                onSaved: (v) => _name = v!.trim(),
              ),
              const SizedBox(height: 14),

              // Email
              TextFormField(
                decoration: _decoration(label: "Email", icon: Icons.email_outlined),
                keyboardType: TextInputType.emailAddress,
                validator: (v) => (v != null && v.contains("@")) ? null : "Enter a valid email",
                onSaved: (v) => _email = v!.trim(),
              ),
              const SizedBox(height: 14),

              // Password
              TextFormField(
                obscureText: _obscure,
                decoration: _decoration(
                  label: "Password",
                  icon: Icons.lock_outline,
                  suffix: IconButton(
                    icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
                validator: (v) => (v != null && v.length >= 6)
                    ? null
                    : "Password must be at least 6 characters",
                onSaved: (v) => _password = v!.trim(),
              ),

              const SizedBox(height: 24),

              // Sign Up button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  onPressed: _submit,
                  child: const Text("Sign Up"),
                ),
              ),

              const SizedBox(height: 16),

              // Terms note (optional)
              Text(
                "By signing up, you agree to our Terms & Privacy Policy.",
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.black45),
                textAlign: TextAlign.center,
              ),
            ]),
          ),
        ),
      ),
    );
  }

  InputDecoration _decoration({required String label, required IconData icon, Widget? suffix}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      suffixIcon: suffix,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      filled: true,
      fillColor: Colors.white,
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      // TODO: integrate with Firebase/Auth or your backend here.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Welcome, $_name! Account created.")),
      );
      Navigator.pop(context); // back to Profile
    }
  }
}