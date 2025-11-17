import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class _T {
  static const bg = Color(0xFFF9F3EE);     // same as Home
  static const accent = Color(0xFFFF8C3A); // same as Home
  static const card = Colors.white;
}

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});
  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  // Demo orders (replace with your data)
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
    {
      "id": "#ORD-20251027-055",
      "date": DateTime(2025, 10, 27, 15, 18),
      "status": "Pending",
      "items": 1,
      "total": 34.20,
      "thumb": "assets/images/4.jpg"
    },
  ];

  final List<String> _tabs = const [
    "All", "Pending", "Paid", "Shipped", "Completed", "Refunded"
  ];

  int _tabIndex = 0;
  String _query = "";

  @override
  Widget build(BuildContext context) {
    final filtered = _orders.where((o) {
      final statusOk = _tabs[_tabIndex] == "All" ? true : o["status"] == _tabs[_tabIndex];
      final queryOk = _query.isEmpty
          ? true
          : (o["id"] as String).toLowerCase().contains(_query.toLowerCase());
      return statusOk && queryOk;
    }).toList();

    return Scaffold(
      backgroundColor: _T.bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _T.accent,
        elevation: 0.5,
        centerTitle: true,
        title: const Text("Transactions"),
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(.06), blurRadius: 10, offset: Offset(0,4))],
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

          // Status chips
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
                      color: selected ? _T.accent : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(.06), blurRadius: 8, offset: Offset(0,3))],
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

          // Content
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
        Text("No transactions yet!", style: GoogleFonts.poppins(fontSize: 16, color: Colors.black54)),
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
      case "Pending": return Colors.orange;
      case "Paid": return Colors.blueAccent;
      case "Shipped": return Colors.deepPurple;
      case "Completed": return Colors.green;
      case "Refunded": return Colors.redAccent;
      default: return Colors.grey;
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
        color: _T.card,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10, offset: Offset(0,4))],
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
                    decoration: BoxDecoration(color: clr.withOpacity(.12), borderRadius: BorderRadius.circular(20)),
                    child: Text(map["status"],
                        style: GoogleFonts.poppins(fontSize: 11, color: clr, fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(width: 8),
                  Text(_dateFmt(map["date"]), style: GoogleFonts.poppins(color: Colors.black54, fontSize: 12)),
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
                    foregroundColor: _T.accent,
                    side: const BorderSide(color: _T.accent),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _T.accent,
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