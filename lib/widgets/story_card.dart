import 'package:flutter/material.dart';

class StoryCard extends StatelessWidget {
  final String name;
  final Color avatarColor;
  final IconData icon;
  final bool isAddStory;
  final String? imageUrl;

  const StoryCard({
    super.key,
    required this.name,
    required this.avatarColor,
    required this.icon,
    this.isAddStory = false,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[200],
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // Background foto atau warna
          Positioned.fill(
            child: imageUrl != null
                ? Image.network(
                    imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Container(color: avatarColor.withOpacity(0.3)),
                  )
                : Container(color: avatarColor.withOpacity(0.3)),
          ),

          // Gradient bawah biar nama kebaca
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                ),
              ),
            ),
          ),

          // Avatar di atas
          Positioned(
            top: 8,
            left: 8,
            child: CircleAvatar(
              radius: 18,
              backgroundColor: avatarColor,
              backgroundImage: imageUrl != null
                  ? NetworkImage(imageUrl!)
                  : null,
              child: imageUrl == null
                  ? Icon(icon, color: Colors.white, size: 18)
                  : null,
            ),
          ),

          // Tombol add kalau isAddStory
          if (isAddStory)
            Positioned(
              top: 44,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF1877F2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 22),
                ),
              ),
            ),

          // Nama di bawah
          Positioned(
            bottom: 8,
            left: 4,
            right: 4,
            child: Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                shadows: [Shadow(blurRadius: 4, color: Colors.black54)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
