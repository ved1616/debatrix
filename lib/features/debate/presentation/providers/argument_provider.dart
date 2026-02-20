import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/models/argument_model.dart';

final argumentStreamProvider =
StreamProvider.family<List<ArgumentModel>, String>((ref, debateId) {
  return FirebaseFirestore.instance
      .collection("arguments")
      .where("debateId", isEqualTo: debateId)
      .snapshots()
      .map((snapshot) {
    final list = snapshot.docs
        .map((doc) => ArgumentModel.fromDoc(doc))
        .toList();

    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  });
});
