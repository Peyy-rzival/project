import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Color primaryColor = const Color(0xFFA94442);
  List<bool> likedPosts = [false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            // aksi menu samping
          },
        ),
        elevation: 0,
      ),

      body: ListView.builder(
        itemCount: likedPosts.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                height: 180,
                color: Colors.grey[400],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        likedPosts[index]
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: primaryColor,
                      ),
                      onPressed: () {
                        setState(() {
                          likedPosts[index] = !likedPosts[index];
                        });
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.comment_outlined, color: primaryColor),
                      onPressed: () {
                        // aksi komentar
                      },
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.share_outlined, color: primaryColor),
                      onPressed: () {
                        // aksi share
                      },
                    ),
                  ],
                ),
              ),
              Divider(thickness: 0.5, color: Colors.grey[400]),
            ],
          );
        },
      ),
    );
  }
}
