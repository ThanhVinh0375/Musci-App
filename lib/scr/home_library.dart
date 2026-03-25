import 'package:flutter/material.dart';

class HomeLibrary extends StatelessWidget {
  const HomeLibrary({super.key});

  static const bgColor = Color(0xFF0D0D0D);
  static const cardColor = Color(0xFF1E1E1E);

  @override
  Widget build(BuildContext context) {
    final playlists = [
      {
        'title': 'Bài hát yêu thích của tôi',
        'subtitle': 'Danh sách phát • 52 bài hát',
        'image': 'https://picsum.photos/seed/fav/120/120',
      },
      {
        'title': 'Nhạc tập Gym',
        'subtitle': 'Thư mục • 120 bài hát',
        'image': 'https://picsum.photos/seed/gym/120/120',
      },
      {
        'title': 'Chill cuối tuần',
        'subtitle': 'Thư mục • 85 bài hát',
        'image': 'https://picsum.photos/seed/chill/120/120',
      },
      {
        'title': 'Focus Flow',
        'subtitle': 'Thư mục • 45 bài hát',
        'image': 'https://picsum.photos/seed/focus/120/120',
      },
      {
        'title': 'Late Night Drive',
        'subtitle': 'Thư mục • 32 bài hát',
        'image': 'https://picsum.photos/seed/night/120/120',
      },
      {
        'title': 'Indie Essentials',
        'subtitle': 'Thư mục • 72 bài hát',
        'image': 'https://picsum.photos/seed/indie/120/120',
      },
    ];

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Thư viện',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1A),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryChip('Tất cả', true),
                    const SizedBox(width: 8),
                    _buildCategoryChip('Folder', false),
                    const SizedBox(width: 8),
                    _buildCategoryChip('Nghệ sĩ', false),
                    const SizedBox(width: 8),
                    _buildCategoryChip('Album', false),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  itemCount: playlists.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = playlists[index];
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              item['image']!,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title']!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item['subtitle']!,
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.more_vert, color: Colors.white54),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF363636) : const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: isActive ? Colors.white : Colors.white24),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.white70,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
