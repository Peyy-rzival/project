import 'package:flutter/material.dart';
import 'home_page.dart';
import 'grup_page.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  final Color primaryColor = const Color(0xFFA94442);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.mail, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.folder, color: Colors.white),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const GrupPage()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.menu_book, color: Colors.white),
              onPressed: () {
                // halaman komunitas (belum dibuat)
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          return Column(
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: primaryColor,
                  child: const Icon(Icons.person, color: Colors.white),
                ),
                title: const Text(
                  "Nama User",
                  style: TextStyle(color: Color(0xFFA94442)),
                ),
                onTap: () {},
              ),
              Divider(color: primaryColor.withOpacity(0.5)),
            ],
          );
        },
      ),
    );
  }
}
