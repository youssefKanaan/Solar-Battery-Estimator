// history.dart
// History page: shows the saved calculations (newest first).

import 'package:flutter/material.dart';

import 'main.dart';

class HistoryPage extends StatelessWidget {
  final List<Map<String, dynamic>> history;

  const HistoryPage({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'HISTORY',
          style: TextStyle(fontWeight: FontWeight.bold, color: kNavy),
        ),
        centerTitle: true,
        backgroundColor: kBackground,
        // Back button returns to the main page
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kNavy),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: history.isEmpty
          ? const Center(
              child: Text(
                'No calculations yet',
                style: TextStyle(fontSize: 18, color: kGray),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: history.length,
              itemBuilder: (context, index) {
                Map<String, dynamic> item = history[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${item['capacity']} Ah  •  ${item['voltage']} V  •  ${item['load']} W  •  ${item['usable']}%',
                              style: const TextStyle(color: kGray),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Usable energy: ${item['energy']} Wh',
                              style: const TextStyle(color: Color(0xFF0B6E5F)),
                            ),
                            Text(
                              'Time: ${item['time']}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: kGray,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Runtime in a yellow box on the right
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: kYellowBox,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${item['runtime']} h',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: kNavy,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
