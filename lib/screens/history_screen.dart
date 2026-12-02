import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final DatabaseHelper db = DatabaseHelper();

  late Future<List<Map<String, dynamic>>> history;

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  void loadHistory() {
    history = db.getHistory();
  }

  Future<void> refreshHistory() async {
    setState(() {
      loadHistory();
    });
    await history;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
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
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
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
                        'MERMAID OCEAN',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: refreshHistory,
                      icon: const Icon(Icons.refresh, color: Colors.white),
                    ),
                  ],
                ),
              ),

              const Text('🐚  🧜‍♀️  🫧', style: TextStyle(fontSize: 55)),

              const Text(
                'Game History',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 29,
                  fontWeight: FontWeight.w900,
                  shadows: [Shadow(color: Color(0xFF185E91), blurRadius: 8)],
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Your magical guessing journey!',
                style: TextStyle(
                  color: Color(0xFF164E70),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: FutureBuilder<List<Map<String, dynamic>>>(
                  future: history,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }

                    if (snapshot.hasError) {
                      return const Center(
                        child: Text(
                          'Error loading history',
                          style: TextStyle(color: Colors.white, fontSize: 17),
                        ),
                      );
                    }

                    final records = snapshot.data ?? [];

                    if (records.isEmpty) {
                      return Center(
                        child: Container(
                          margin: const EdgeInsets.all(25),
                          padding: const EdgeInsets.all(25),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFFFFF),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('🐚', style: TextStyle(fontSize: 55)),
                              SizedBox(height: 12),
                              Text(
                                'No History Yet!',
                                style: TextStyle(
                                  color: Color(0xFF7542B9),
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Play the game to see your guesses here.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF176B91),
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: records.length,
                      itemBuilder: (context, index) {
                        final item = records[index];
                        final result = item['result'].toString();

                        final isCorrect = result == 'Correct';

                        final isLow = result == 'Too Low';

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFFFFF),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x33302C79),
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE7C9FF),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  '${item['guess']}',
                                  style: const TextStyle(
                                    color: Color(0xFF7542B9),
                                    fontSize: 19,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 14),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Guess #${records.length - index}',
                                      style: const TextStyle(
                                        color: Color(0xFF176B91),
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      'Result: $result',
                                      style: TextStyle(
                                        color: isCorrect
                                            ? Colors.green
                                            : isLow
                                            ? Colors.orange
                                            : Colors.red,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Icon(
                                isCorrect
                                    ? Icons.emoji_events
                                    : isLow
                                    ? Icons.arrow_upward
                                    : Icons.arrow_downward,
                                color: isCorrect
                                    ? Colors.amber
                                    : const Color(0xFF36AFC1),
                                size: 30,
                              ),
                            ],
                          ),
                        );
                      },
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
}
