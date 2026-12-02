import 'package:flutter/material.dart';
import 'game_screen.dart';
import 'history_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? const [
                    Color(0xFF07172F),
                    Color(0xFF142D50),
                    Color(0xFF352653),
                  ]
                : const [
                    Color(0xFF087EAA),
                    Color(0xFF35C6D8),
                    Color(0xFFB5EAF0),
                    Color(0xFFEAD8FF),
                  ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: constraints.maxWidth > 520
                        ? 520
                        : constraints.maxWidth,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 8,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Header
                          Row(
                            children: [
                              const Spacer(),
                              Text(
                                '🫧 UNDER THE SEA 🐚',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    isDark = !isDark;
                                  });
                                },
                                icon: Icon(
                                  isDark ? Icons.light_mode : Icons.dark_mode,
                                  color: Colors.white,
                                  size: 26,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // Game Title
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF263B59)
                                  : const Color(0xFFFFF0FC),
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                color: const Color(0xFFFFD58B),
                                width: 2,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'NUMBER',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w900,
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF7542B9),
                                    letterSpacing: 3,
                                  ),
                                ),
                                Text(
                                  'GUESSING GAME',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 23,
                                    fontWeight: FontWeight.w900,
                                    color: isDark
                                        ? const Color(0xFF8CEBFF)
                                        : const Color(0xFF079DB7),
                                  ),
                                ),
                                const Text(
                                  '✦ THINK • GUESS • WIN ✦',
                                  style: TextStyle(
                                    color: Color(0xFFE05AA9),
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Mermaid Picture
                          Container(
                            height: 190,
                            width: 190,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [
                                  Colors.white,
                                  Color(0xFFD9FAFF),
                                  Color(0xFFF8DFFF),
                                ],
                              ),
                              border: Border.all(color: Colors.white, width: 4),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x663E6EAB),
                                  blurRadius: 20,
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/mermaid_character.png',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Center(
                                    child: Text(
                                      '🧜‍♀️',
                                      style: TextStyle(fontSize: 100),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'Welcome, Little Explorer!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              shadows: [
                                Shadow(color: Color(0xFF286B9A), blurRadius: 8),
                              ],
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            'Help the Mermaid find the secret number!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: isDark
                                  ? const Color(0xFFD5D9FF)
                                  : const Color(0xFF164E70),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 18),

                          // Play Now
                          oceanButton(
                            title: 'PLAY NOW',
                            icon: Icons.play_circle_fill,
                            color: const Color(0xFFE85DB7),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const GameScreen(),
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 12),

                          // Game History
                          oceanButton(
                            title: 'GAME HISTORY',
                            icon: Icons.history_rounded,
                            color: const Color(0xFF078FB5),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const HistoryScreen(),
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 14),

                          const Text(
                            '🐚 ✨ 🫧 ⭐ 🪸',
                            style: TextStyle(fontSize: 25),
                          ),

                          Text(
                            'Have Fun • Think Smart • Win Big',
                            style: TextStyle(
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF493779),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget oceanButton({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 27),
        label: Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: const BorderSide(color: Colors.white, width: 2),
          ),
        ),
      ),
    );
  }
}
