import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/leaderboard_provider.dart';

class LeaderboardScreen extends ConsumerWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final leaderboard = ref.watch(leaderboardProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Leaderboard")),
      body: leaderboard.when(
        data: (snapshot) {
          final users = snapshot.docs;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              final data =
              user.data() as Map<String, dynamic>;

              return ListTile(
                leading: Text("#${index + 1}"),
                title: Text(data['username'] ?? ''),
                trailing:
                Text("⭐ ${data['reputation'] ?? 0}"),
              );
            },
          );
        },
        loading: () =>
        const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }
}