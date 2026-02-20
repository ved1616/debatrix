import 'package:flutter/material.dart';
import '../../data/models/debate_model.dart';
import '../screens/debate_detail_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DebateCard extends StatelessWidget {
  final DebateModel debate;

  const DebateCard({super.key, required this.debate});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<QuerySnapshot>(
      future: FirebaseFirestore.instance
          .collection("arguments")
          .where("debateId", isEqualTo: debate.id)
          .get(),
      builder: (context, snapshot) {
        int support = 0;
        int oppose = 0;

        if (snapshot.hasData) {
          for (var doc in snapshot.data!.docs) {
            if (doc["side"] == "support") support++;
            if (doc["side"] == "oppose") oppose++;
          }
        }

        final total = support + oppose;
        final supportPercent =
        total == 0 ? 0.5 : support / total;

        return Card(
          elevation: 3,
          margin: const EdgeInsets.symmetric(
              vertical: 10, horizontal: 8),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      DebateDetailScreen(debate: debate),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    debate.title,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(debate.description),
                  const SizedBox(height: 14),

                  // Winner bar
                  ClipRRect(
                    borderRadius:
                    BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: supportPercent,
                      minHeight: 8,
                      backgroundColor: Colors.red.shade200,
                      valueColor:
                      const AlwaysStoppedAnimation(
                          Colors.green),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Support: $support"),
                      Text("Oppose: $oppose"),
                      Text("Total: $total"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
