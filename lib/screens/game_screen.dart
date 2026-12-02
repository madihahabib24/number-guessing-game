import 'dart:math';
import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final DatabaseHelper db = DatabaseHelper();
  final TextEditingController controller = TextEditingController();

  int secretNumber = Random().nextInt(100) + 1;
  int attempts = 0;
  int score = 0;

  bool won = false;
  bool isDark = false;

  String message = 'Guess a number between 1 and 100!';

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  Future<void> checkGuess() async {
    if (won) return;

    int? guess = int.tryParse(controller.text.trim());

    if (guess == null || guess < 1 || guess > 100) {
      setState(() {
        message = '🐚 Please enter a number from 1 to 100!';
      });
      return;
    }

    String result;

    if (guess == secretNumber) {
      result = 'Correct';
    } else if (guess < secretNumber) {
      result = 'Too Low';
    } else {
      result = 'Too High';
    }

    setState(() {
      attempts++;

      if (result == 'Correct') {
        won = true;
        score = max(0, 100 - (attempts - 1) * 10);
        message = '🎉 Amazing! You found the magic number!';
      } else if (result == 'Too Low') {
        message = '⬆️ Too Low! Try a Higher Number!';
      } else {
        message = '⬇️ Too High! Try a Lower Number!';
      }

      controller.clear();
    });

    try {
      await db.insertHistory(guess, result);
    } catch (e) {
      debugPrint('History error: $e');
    }
  }

  void restartGame() {
    setState(() {
      secretNumber = Random().nextInt(100) + 1;
      attempts = 0;
      score = 0;
      won = false;
      message = 'Guess a number between 1 and 100!';
      controller.clear();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Color get cardColor =>
      isDark ? const Color(0xFF263B59) : const Color(0xFFEFFFFF);

  Color get textColor => isDark ? Colors.white : const Color(0xFF7542B9);

  Color get secondaryText =>
      isDark ? const Color(0xFFB8DDF5) : const Color(0xFF176B91);

  Widget oceanCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: cardColor.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDark ? const Color(0xFF8DABDB) : Colors.white,
          width: 2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x44302C79),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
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
                    Color(0xFF36C6D8),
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
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: 440,
                    height: 760,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Header
                          Row(
                            children: [
                              IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Colors.white,
                                ),
                              ),
                              const Expanded(
                                child: Text(
                                  'MERMAID OCEAN GAME',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Change Theme',
                                onPressed: toggleTheme,
                                icon: Icon(
                                  isDark ? Icons.light_mode : Icons.dark_mode,
                                  color: Colors.white,
                                  size: 27,
                                ),
                              ),
                            ],
                          ),

                          // Mermaid
                          const Text('🧜‍♀️', style: TextStyle(fontSize: 65)),

                          // Title
                          const Text(
                            'Find the Magic Number!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              shadows: [
                                Shadow(color: Color(0xFF185E91), blurRadius: 8),
                              ],
                            ),
                          ),

                          Text(
                            'Help the Mermaid discover her secret number!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: isDark
                                  ? const Color(0xFFD5D9FF)
                                  : const Color(0xFF164E70),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          // Number input
                          oceanCard(
                            child: Column(
                              children: [
                                Text(
                                  '✨ ENTER YOUR LUCKY NUMBER ✨',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Text(
                                  'Choose any number from 1 to 100',
                                  style: TextStyle(
                                    color: secondaryText,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                TextField(
                                  controller: controller,
                                  enabled: !won,
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Enter 1 - 100',
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                      vertical: 13,
                                    ),
                                    filled: true,
                                    fillColor: isDark
                                        ? const Color(0xFF172943)
                                        : const Color(0xFFF5E9FF),
                                    hintStyle: TextStyle(
                                      color: isDark
                                          ? Colors.white54
                                          : Colors.grey,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                  onSubmitted: (_) => checkGuess(),
                                ),
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  height: 48,
                                  child: ElevatedButton.icon(
                                    onPressed: won ? null : checkGuess,
                                    icon: const Icon(Icons.auto_awesome),
                                    label: const Text(
                                      'CHECK MY GUESS',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFE85DB7),
                                      foregroundColor: Colors.white,
                                      disabledBackgroundColor: Colors.grey,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Result message
                          oceanCard(
                            child: Row(
                              children: [
                                Text(
                                  won ? '🏆' : '🫧',
                                  style: const TextStyle(fontSize: 34),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    message,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: textColor,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Attempts and score
                          Row(
                            children: [
                              Expanded(
                                child: oceanCard(
                                  child: Column(
                                    children: [
                                      const Text(
                                        '🎯',
                                        style: TextStyle(fontSize: 27),
                                      ),
                                      Text(
                                        'ATTEMPTS',
                                        style: TextStyle(
                                          color: textColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Text(
                                        '$attempts',
                                        style: const TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.w900,
                                          color: Color(0xFF36C6D8),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: oceanCard(
                                  child: Column(
                                    children: [
                                      const Text(
                                        '⭐',
                                        style: TextStyle(fontSize: 27),
                                      ),
                                      Text(
                                        'SCORE',
                                        style: TextStyle(
                                          color: textColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Text(
                                        '$score',
                                        style: const TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.w900,
                                          color: Color(0xFF36C6D8),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Play Again
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton.icon(
                              onPressed: restartGame,
                              icon: const Icon(Icons.refresh_rounded),
                              label: const Text(
                                'PLAY AGAIN',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF7542B9),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                            ),
                          ),

                          const Text(
                            '🐚 ✨ 🫧 🪸 ⭐',
                            style: TextStyle(fontSize: 24),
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
}
