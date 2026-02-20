import 'package:cloud_firestore/cloud_firestore.dart';

class ArgumentModel {
  final String id;
  final String userId;
  final String debateId;
  final String content;
  final String side;
  final String? parentId;
  final int votes;
  final Timestamp createdAt;

  ArgumentModel({
    required this.id,
    required this.userId,
    required this.debateId,
    required this.content,
    required this.side,
    required this.parentId,
    required this.votes,
    required this.createdAt,
  });

  factory ArgumentModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw Exception("Argument document data is null");
    }

    return ArgumentModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      debateId: data['debateId'] ?? '',
      content: data['content'] ?? '',
      side: data['side'] ?? 'support',
      parentId: data['parentId'],
      votes: (data['votes'] ?? 0) as int,
      createdAt: data['createdAt'] is Timestamp
          ? data['createdAt']
          : Timestamp.now(),
    );
  }
}