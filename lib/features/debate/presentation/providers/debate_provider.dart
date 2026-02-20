import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/models/debate_model.dart';

final debateStreamProvider =
StreamProvider<List<DebateModel>>((ref) {
  return FirebaseFirestore.instance
      .collection("debates")
      .orderBy("createdAt", descending: true)
      .snapshots()
      .map((snapshot) =>
      snapshot.docs.map((e) => DebateModel.fromDoc(e)).toList());
});
