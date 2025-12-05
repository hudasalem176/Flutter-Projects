import 'package:flutter/material.dart';

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = [
      {'title': 'Stick to a schedule', 'desc': 'Go to bed and get up at the same time every day.'},
      {'title': 'Pay attention to diet', 'desc': 'Don\'t go to bed hungry or stuffed. Avoid caffeine and alcohol.'},
      {'title': 'Create a restful environment', 'desc': 'Keep your room cool, dark and quiet.'},
      {'title': 'Limit daytime naps', 'desc': 'Long daytime naps can interfere with nighttime sleep.'},
      {'title': 'Manage worries', 'desc': 'Try to resolve your worries or concerns before bedtime.'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sleep Tips', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.white.withOpacity(0.05),
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.white10),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.lightbulb_outline, color: Theme.of(context).colorScheme.primary),
              ),
              title: Text(
                tips[index]['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  tips[index]['desc']!,
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}