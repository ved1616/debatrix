import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final leaderboardProvider =
StreamProvider<QuerySnapshot>((ref) {
  return FirebaseFirestore.instance
      .collection("users")
      .orderBy("reputation", descending: true)
      .limit(20)
      .snapshots();
});