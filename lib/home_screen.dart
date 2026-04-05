import 'package:flutter/material.dart';
import 'widgets/navbar.dart';
import 'widgets/story_card.dart';
import 'widgets/post_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9EBEE),
      appBar: _buildAppBar(),
      body: _currentIndex == 0 ? _buildHomeBody() : _buildPlaceholder(),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      titleSpacing: 12,
      title: const Text(
        'facebook',
        style: TextStyle(
          color: Color(0xFF1877F2),
          fontSize: 26,
          fontWeight: FontWeight.bold,
          fontFamily: 'serif',
        ),
      ),
      actions: [
        _AppBarButton(icon: Icons.search, onTap: () {}),
        _AppBarButton(icon: Icons.chat_bubble, onTap: () {}),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildHomeBody() {
    return ListView(
      children: [
        // What's on your mind
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
          child: Column(
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFF1877F2),
                    child: Icon(Icons.person, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Text(
                          'Apa yang Anda pikirkan?',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Divider(color: Colors.grey[300], height: 1),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _PostActionChip(
                    icon: Icons.videocam,
                    label: 'Video Langsung',
                    color: Colors.red,
                  ),
                  _PostActionChip(
                    icon: Icons.photo,
                    label: 'Foto/Video',
                    color: Colors.green,
                  ),
                  _PostActionChip(
                    icon: Icons.emoji_emotions,
                    label: 'Perasaan',
                    color: Colors.orange,
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // Story section
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(12, 12, 0, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 10, right: 12),
                child: Text(
                  'Cerita',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 160,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    StoryCard(
                      name: 'Buat Cerita',
                      avatarColor: Color(0xFF1877F2),
                      icon: Icons.add,
                      isAddStory: true,
                    ),
                    StoryCard(
                      name: 'Budi Santoso',
                      avatarColor: Colors.orange,
                      icon: Icons.person,
                      imageUrl: 'https://picsum.photos/seed/budi/200/300',
                    ),
                    StoryCard(
                      name: 'Siti Rahayu',
                      avatarColor: Colors.purple,
                      icon: Icons.person,
                      imageUrl: 'https://picsum.photos/seed/siti/200/300',
                    ),
                    StoryCard(
                      name: 'Andi Pratama',
                      avatarColor: Colors.green,
                      icon: Icons.person,
                      imageUrl: 'https://picsum.photos/seed/andi/200/300',
                    ),
                    StoryCard(
                      name: 'Dewi Lestari',
                      avatarColor: Colors.red,
                      icon: Icons.person,
                      imageUrl: 'https://picsum.photos/seed/dewi/200/300',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // Posts
        PostCard(
          name: 'Budi Santoso',
          time: '2 jam yang lalu',
          content:
              'Alhamdulillah hari ini cuaca cerah banget di Jember! Cocok buat ngopi santai sambil kerja dari rumah ☕☀️',
          avatarColor: Colors.orange,
          avatarIcon: Icons.person,
          likes: 42,
          comments: 8,
          shares: 3,
        ),
        PostCard(
          name: 'Siti Rahayu',
          time: '4 jam yang lalu',
          content:
              'Selamat pagi semua! Jangan lupa sarapan ya sebelum beraktivitas. Kesehatan itu nomor satu 🌟',
          avatarColor: Colors.purple,
          avatarIcon: Icons.person,
          likes: 128,
          comments: 24,
          shares: 11,
        ),
        PostCard(
          name: 'Andi Pratama',
          time: '6 jam yang lalu',
          content:
              'Baru selesai ngoding sampai subuh 😅 Akhirnya fitur baru berhasil jalan juga! Semangat buat teman-teman yang lagi berjuang dengan tugas dan project kalian 💪🔥',
          avatarColor: Colors.green,
          avatarIcon: Icons.person,
          likes: 89,
          comments: 15,
          shares: 5,
        ),
        PostCard(
          name: 'Dewi Lestari',
          time: '8 jam yang lalu',
          content:
              'Weekend kemarin jalan-jalan ke pantai Papuma, viewnya bagus banget! Highly recommend buat yang belum pernah ke sana 🌊🏖️',
          avatarColor: Colors.red,
          avatarIcon: Icons.person,
          likes: 215,
          comments: 37,
          shares: 19,
        ),
      ],
    );
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.construction, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 12),
          Text(
            'Halaman ini belum tersedia',
            style: TextStyle(color: Colors.grey[500], fontSize: 16),
          ),
        ],
      ),
    );
  }
}

// ─── Helper Widgets ───────────────────────────

class _AppBarButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _AppBarButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 8),
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: Color(0xFFE4E6EB),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: Colors.black87),
      ),
    );
  }
}

class _PostActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _PostActionChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: color, size: 20),
      label: Text(
        label,
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
