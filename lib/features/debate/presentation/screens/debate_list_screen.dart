import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/debate_provider.dart';
import '../widgets/debate_card.dart';
import 'create_debate_screen.dart';

class DebateListScreen extends ConsumerWidget {
  const DebateListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final debates = ref.watch(debateStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Trending Debates"),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text("New Debate"),
        icon: const Icon(Icons.add),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const CreateDebateScreen(),
          ),
        ),
      ),
      body: debates.when(
        data: (list) {
          if (list.isEmpty) {
            return const Center(child: Text("No debates yet"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: list.length,
            itemBuilder: (_, index) =>
                DebateCard(debate: list[index]),
          );
        },
        loading: () =>
        const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }
}
