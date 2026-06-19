import 'package:flutter/material.dart';

class SearchLayout extends StatefulWidget {
  const SearchLayout({super.key});
  @override
  State<SearchLayout> createState() => CreateStateLayout();
}

class CreateStateLayout extends State<SearchLayout> {
  final TextEditingController search = TextEditingController();
  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 4,
                child: TextField(
                  controller: search,
                  style: TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Search...',
                    hintStyle: TextStyle(color: Colors.white),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(color: Color(0xFF4A3A3A)),
                    ),
                    filled: true,
                    fillColor: Color(0xFF4A3A3A),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.0, vertical: 5.0),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color(0xFF4A3A3A),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Icon(Icons.search, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
