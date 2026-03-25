import 'dart:ui';
import 'package:flutter/material.dart';
import 'play_songs.dart';

class HomeUsersScreen extends StatefulWidget {
  const HomeUsersScreen({super.key});

  @override
  State<HomeUsersScreen> createState() => _HomeUsersScreenState();
}

class _HomeUsersScreenState extends State<HomeUsersScreen>
    with SingleTickerProviderStateMixin {
  static const bgColor = Color(0xFF0D0D0D);

  int selectedTab = 0;
  int playingIndex = 0;
  bool isPlaying = true;

  late final AnimationController _pulseController;

  final topArtists = [
    'Lana Del Rey',
    'Billie Eilish',
    'Kendrick Lamar',
    'Adele',
    'Coldplay',
  ];

  final recentSongs = [
    {'title': 'Midnight City', 'artist': 'M83'},
    {'title': 'After Hours', 'artist': 'The Weeknd'},
    {'title': 'Selfless', 'artist': 'The Strokes'},
    {'title': 'Slow Dancing in the Dark', 'artist': 'Joji'},
    {'title': 'Plastic Love', 'artist': 'Mariya Takeuchi'},
    {'title': 'Pink + White', 'artist': 'Frank Ocean'},
    {'title': 'Telepatía', 'artist': 'Kali Uchis'},
  ];

  final favoriteSongs = [
    {'title': 'Bad Guy', 'artist': 'Billie Eilish'},
    {'title': 'Sunflower', 'artist': 'Post Malone'},
    {'title': 'Royals', 'artist': 'Lorde'},
    {'title': 'HUMBLE.', 'artist': 'Kendrick Lamar'},
  ];

  final genreSongs = [
    {'title': 'On My Mind', 'artist': 'Jorja Smith'},
    {'title': 'Youngblood', 'artist': '5 Seconds of Summer'},
    {'title': 'Dreams', 'artist': 'Fleetwood Mac'},
    {'title': 'Faded', 'artist': 'Alan Walker'},
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get _currentSongs {
    switch (selectedTab) {
      case 1:
        return favoriteSongs;
      case 2:
        return genreSongs;
      default:
        return recentSongs;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tabs = ['Gần đây', 'Favorites', 'Genre'];

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF121212).withOpacity(0.95),
                  const Color(0xFF0A0A0A).withOpacity(0.95),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
              child: Container(color: Colors.black.withOpacity(0.22)),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Chào buổi tối, Alex!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'hãy nghe vài giai điệu bạn yêu thích',
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1E1E),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.settings,
                          color: Colors.white54,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Số liệu gần đây',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: topArtists.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        return Container(
                          width: 120,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E1E1E),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.deepPurple,
                                child: Text(
                                  topArtists[index]
                                      .split(' ')
                                      .map((e) => e[0])
                                      .take(2)
                                      .join(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                topArtists[index],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'Top Artist',
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Nghe gần đây',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            isPlaying = true;
                            playingIndex = 0;
                          });
                        },
                        icon: const Icon(Icons.play_arrow, size: 18),
                        label: const Text(
                          'Play All',
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: List.generate(
                      tabs.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () => setState(() => selectedTab = index),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: selectedTab == index
                                  ? const Color(0xFF363636)
                                  : const Color(0xFF1A1A1A),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: selectedTab == index
                                    ? Colors.white
                                    : Colors.white24,
                              ),
                            ),
                            child: Text(
                              tabs[index],
                              style: TextStyle(
                                color: selectedTab == index
                                    ? Colors.white
                                    : Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.separated(
                      itemCount: _currentSongs.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final song = _currentSongs[index];
                        final isActive = index == playingIndex && isPlaying;
                        InkWell(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PlaySongsScreen(),
                            ),
                          ),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? const Color(0xFF222B2D)
                                  : const Color(0xFF1E1E1E),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isActive
                                    ? Colors.greenAccent
                                    : Colors.white10,
                              ),
                            ),
                            child: Row(
                              children: [
                                Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    if (isActive)
                                      AnimatedBuilder(
                                        animation: _pulseController,
                                        builder: (context, child) {
                                          final scale =
                                              0.9 + 0.15 * _pulseController.value;
                                          final opacity =
                                              0.6 - 0.35 * _pulseController.value;
                                          return Transform.scale(
                                            scale: scale,
                                            child: Container(
                                              width: 60,
                                              height: 60,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.greenAccent
                                                    .withOpacity(opacity),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        'https://picsum.photos/seed/${song['title']}/80/80',
                                        width: 56,
                                        height: 56,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        song['title']!,
                                        style: TextStyle(
                                          color: isActive
                                              ? Colors.limeAccent
                                              : Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        song['artist']!,
                                        style: TextStyle(
                                          color: isActive
                                              ? Colors.white70
                                              : Colors.white54,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    isActive && isPlaying
                                        ? Icons.pause_circle_filled
                                        : Icons.play_circle_fill,
                                    color: isActive
                                        ? Colors.greenAccent
                                        : Colors.white70,
                                    size: 28,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      if (playingIndex == index) {
                                        isPlaying = !isPlaying;
                                      } else {
                                        playingIndex = index;
                                        isPlaying = true;
                                      }
                                    });
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.more_horiz,
                                    color: Colors.white54,
                                  ),
                                  onPressed: () {
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: const Color(0xFF1C1C1C),
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(20),
                                        ),
                                      ),
                                      builder: (context) => Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ListTile(
                                            leading: const Icon(
                                              Icons.play_arrow,
                                              color: Colors.white,
                                            ),
                                            title: const Text(
                                              'Play now',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            onTap: () {
                                              Navigator.pop(context);
                                              setState(() {
                                                playingIndex = index;
                                                isPlaying = true;
                                              });
                                            },
                                          ),
                                          ListTile(
                                            leading: const Icon(
                                              Icons.playlist_add,
                                              color: Colors.white,
                                            ),
                                            title: const Text(
                                              'Add to Playlist',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            onTap: () => Navigator.pop(context),
                                        ),
                                        ListTile(
                                          leading: const Icon(
                                            Icons.share,
                                            color: Colors.white,
                                          ),
                                          title: const Text(
                                            'Share',
                                            style: TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                          onTap: () => Navigator.pop(context),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
