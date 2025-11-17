import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          "Search",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            CupertinoSearchTextField(
              placeholder: "Search your favorite product",
              padding: const EdgeInsets.all(14),
              prefixIcon: const Icon(CupertinoIcons.search, size: 24),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: query.isEmpty
                  ? Center(
                      child: Text(
                        "Type something to search",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.black38,
                        ),
                      ),
                    )
                  : Center(
                      child: Text(
                        "Searching for \"$query\"...",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}