import 'package:flutter/material.dart';
import '../../data/models/argument_model.dart';
import '../../data/services/vote_service.dart';

class ArgumentTile extends StatelessWidget {
  final ArgumentModel argument;
  final VoidCallback onReply;

  const ArgumentTile({
    super.key,
    required this.argument,
    required this.onReply,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(argument.content),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.thumb_up),
                  onPressed: () {
                    VoteService.voteArgument(
                      argumentId: argument.id,
                      debateId: argument.debateId,
                      argumentOwnerId: argument.userId,
                      voteType: "upvote",
                    );
                  },
                ),
                Text(argument.votes.toString()),
                const SizedBox(width: 16),
                TextButton(
                  onPressed: onReply,
                  child: const Text("Reply"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}