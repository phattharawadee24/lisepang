import 'package:flutter/material.dart';

class Lisepang extends StatefulWidget {
  const Lisepang({super.key});

  @override
  State<Lisepang> createState() => MyListPangState();
}

class MyListPangState extends State<Lisepang> {
  final List<String> items = List<String>.generate(10, (i) => "Item $i");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F8),
      appBar: AppBar(
        title: const Text(
          'Lise pang',
          style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.2),
        ),
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1A1A1A),
        surfaceTintColor: Colors.transparent,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFE5E5E8)),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: items.length,
        separatorBuilder: (context, index) => const Divider(
          height: 1,
          thickness: 1,
          color: Color(0xFFEDEDEF),
          indent: 20,
          endIndent: 20,
        ),
        itemBuilder: (context, index) {
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 6,
            ),
            title: Text(
              items[index],
              style: const TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1A1A1A),
              ),
            ),
            // ปุ่มไอคอนลูกศรด้านขวา — ยังไม่ผูก action ใด ๆ (กดไม่ได้)
            trailing: IconButton(
              icon: const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFFB0B0B5),
                size: 24,
              ),
              onPressed: null,
              splashRadius: 20,
              tooltip: null,
            ),
          );
        },
      ),
    );
  }
}
