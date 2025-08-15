import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'chat_page.dart';

class KomunitasPage extends StatefulWidget {
  const KomunitasPage({super.key});

  @override
  State<KomunitasPage> createState() => _KomunitasPageState();
}

class _KomunitasPageState extends State<KomunitasPage> {
  final Color primaryColor = const Color(0xFFA94442);
  List<bool> joinedCommunities = [false, false, false, false, false];
  List<bool> likedCommunities = [false, false, false, false, false];
  int _currentIndex = 2;

  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text('Komunitas', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.mail, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChatPage()),
              );
            },
          ),
        ],
        elevation: 0,
      ),

      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Pencarian komunitas
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari komunitas...',
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 20,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Header komunitas
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                'Komunitas Populer',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ),
          ),

          // Daftar komunitas
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return _buildCommunityCard(index, context);
            }, childCount: joinedCommunities.length),
          ),
        ],
      ),

      bottomNavigationBar: BottomAppBar(
        color: primaryColor,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChatPage()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.people, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.person, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommunityCard(int index, BuildContext context) {
    final List<String> communityNames = [
      "Komunitas Teknik",
      "Komunitas Seni",
      "Komunitas Olahraga",
      "Komunitas Bisnis",
      "Komunitas Musik",
    ];

    final List<String> communityDescriptions = [
      "Diskusi seputar teknologi dan inovasi terkini",
      "Wadah ekspresi seni dan kreativitas mahasiswa",
      "Komunitas untuk pecinta olahraga kampus",
      "Berbagi ide bisnis dan pengembangan usaha",
      "Komunitas untuk musisi dan pecinta musik",
    ];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CommunityDetailPage(
              communityName: communityNames[index],
              isJoined: joinedCommunities[index],
              isLiked: likedCommunities[index],
              onLikeChanged: (value) {
                setState(() {
                  likedCommunities[index] = value;
                });
              },
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header komunitas
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          communityNames[index],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: joinedCommunities[index]
                              ? Colors.grey[300]
                              : primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            joinedCommunities[index] =
                                !joinedCommunities[index];
                          });
                        },
                        child: Text(
                          joinedCommunities[index] ? 'Keluar' : 'Gabung',
                          style: TextStyle(
                            color: joinedCommunities[index]
                                ? Colors.black
                                : Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  Text(
                    communityDescriptions[index],
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),

                  const SizedBox(height: 15),
                  // Info anggota
                  Row(
                    children: [
                      Icon(Icons.people, color: primaryColor, size: 16),
                      const SizedBox(width: 5),
                      Text(
                        '${index * 100 + 250} Anggota',
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                      const SizedBox(width: 15),
                      Icon(Icons.chat_bubble, color: primaryColor, size: 16),
                      const SizedBox(width: 5),
                      Text(
                        '${index * 10 + 15} Diskusi',
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Action buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      likedCommunities[index]
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: likedCommunities[index]
                          ? Colors.red
                          : primaryColor,
                    ),
                    onPressed: () {
                      setState(() {
                        likedCommunities[index] = !likedCommunities[index];
                      });
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.comment_outlined, color: primaryColor),
                    onPressed: () {},
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(Icons.share_outlined, color: primaryColor),
                    onPressed: () {
                      _shareCommunity(communityNames[index]);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _shareCommunity(String communityName) {
    final String message =
        "Lihat komunitas $communityName di aplikasi Campus Talk! "
        "Bergabunglah sekarang untuk berdiskusi dan berbagi ide. "
        "Download aplikasinya di: https://example.com/campustalk";

    Share.share(message, subject: "Komunitas $communityName");
  }
}

// Halaman Detail Komunitas
class CommunityDetailPage extends StatefulWidget {
  final String communityName;
  final bool isJoined;
  final bool isLiked;
  final ValueChanged<bool> onLikeChanged;

  const CommunityDetailPage({
    super.key,
    required this.communityName,
    required this.isJoined,
    required this.isLiked,
    required this.onLikeChanged,
  });

  @override
  State<CommunityDetailPage> createState() => _CommunityDetailPageState();
}

class _CommunityDetailPageState extends State<CommunityDetailPage> {
  late bool _isLiked;
  late bool _isJoined;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.isLiked;
    _isJoined = widget.isJoined;
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFFA94442);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text(widget.communityName),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header komunitas
            Container(
              height: 200,
              color: Colors.grey[400],
              child: Stack(
                children: [
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            _isLiked ? Icons.favorite : Icons.favorite_border,
                            color: _isLiked ? Colors.red : Colors.white,
                            size: 30,
                          ),
                          onPressed: () {
                            setState(() {
                              _isLiked = !_isLiked;
                              widget.onLikeChanged(_isLiked);
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.share,
                            color: Colors.white,
                            size: 30,
                          ),
                          onPressed: () {
                            _shareCommunity(widget.communityName);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.communityName,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isJoined
                              ? Colors.grey[300]
                              : primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            _isJoined = !_isJoined;
                          });
                        },
                        child: Text(
                          _isJoined ? 'Keluar' : 'Gabung',
                          style: TextStyle(
                            color: _isJoined ? Colors.black : Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    "Deskripsi Komunitas",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Ini adalah komunitas untuk mahasiswa yang tertarik dengan teknologi dan inovasi terkini. "
                    "Kami membahas perkembangan terbaru di dunia IT, berbagi proyek, dan saling membantu "
                    "dalam memecahkan masalah teknis. Bergabunglah untuk mendapatkan akses ke workshop, "
                    "webinar, dan kesempatan networking dengan profesional di industri.",
                    style: TextStyle(fontSize: 16),
                    textAlign: TextAlign.justify,
                  ),

                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoBox("Anggota", "1.245"),
                      _buildInfoBox("Diskusi", "342"),
                      _buildInfoBox("Acara", "12"),
                    ],
                  ),

                  const SizedBox(height: 30),
                  const Text(
                    "Postingan Terbaru",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  _buildPostPreview(),
                  _buildPostPreview(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _shareCommunity(String communityName) {
    final String message =
        "Lihat komunitas $communityName di aplikasi Campus Talk! "
        "Bergabunglah sekarang untuk berdiskusi dan berbagi ide. "
        "Download aplikasinya di: https://example.com/campustalk";

    Share.share(message, subject: "Komunitas $communityName");
  }

  Widget _buildInfoBox(String title, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(title, style: const TextStyle(fontSize: 16, color: Colors.grey)),
      ],
    );
  }

  Widget _buildPostPreview() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "John Doe",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "2 jam yang lalu",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            "Hari ini kita akan membahas tentang perkembangan terbaru dalam dunia AI. "
            "Ada yang sudah mencoba model GPT-4 terbaru?",
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.favorite_border, size: 20),
                onPressed: () {},
              ),
              const Text("42"),
              const SizedBox(width: 20),
              IconButton(
                icon: const Icon(Icons.comment, size: 20),
                onPressed: () {},
              ),
              const Text("8"),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                iconSize: 20,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
