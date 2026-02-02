import 'package:flutter/material.dart';
import '../data/commandments_data.dart';

import 'reflection_detail_screen.dart';

class CommandmentsListScreen extends StatelessWidget {
  const CommandmentsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Os 10 Mandamentos')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: commandmentsData.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final commandment = commandmentsData[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).primaryColor,
                child: Text(
                  commandment.romanNumeral,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                commandment.shortText,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontSize: 16),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ReflectionDetailScreen(commandment: commandment),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
