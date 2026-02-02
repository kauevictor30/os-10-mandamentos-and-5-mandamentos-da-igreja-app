import 'package:flutter/material.dart';
import '../models/commandment.dart';
import '../data/commandments_data.dart';
import 'reflection_detail_screen.dart';

class CommandmentsListScreen extends StatelessWidget {
  const CommandmentsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mandamentos'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Lei de Deus (10)'),
              Tab(text: 'Lei da Igreja (5)'),
            ],
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(context, commandmentsData, Colors.blue),
            _buildList(context, churchCommandments, Colors.purple),
          ],
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    List<Commandment> data,
    Color baseColor,
  ) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: data.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final commandment = data[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: baseColor,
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
    );
  }
}
