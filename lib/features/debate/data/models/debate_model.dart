import 'package:cloud_firestore/cloud_firestore.dart';

class DebateModel {
  final String id;
  final String title;
  final String description;
  final Timestamp createdAt;

  DebateModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  factory DebateModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DebateModel(
      id: doc.id,
      title: data['title'],
      description: data['description'],
      createdAt: data['createdAt'],
    );
  }
}
