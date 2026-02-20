import 'package:cloud_firestore/cloud_firestore.dart';

abstract class DebateRemoteDataSource {
  Future<void> createDebate(Map<String, dynamic> data);
  Stream<QuerySnapshot> getDebates();
  Future<void> addArgument(Map<String, dynamic> data);
  Stream<QuerySnapshot> getArguments(String debateId);
}

class DebateRemoteDataSourceImpl implements DebateRemoteDataSource {
  final FirebaseFirestore firestore;

  DebateRemoteDataSourceImpl(this.firestore);

  @override
  Future<void> createDebate(Map<String, dynamic> data) async {
    await firestore.collection("debates").add(data);
  }

  @override
  Stream<QuerySnapshot> getDebates() {
    return firestore
        .collection("debates")
        .orderBy("createdAt", descending: true)
        .snapshots();
  }

  @override
  Future<void> addArgument(Map<String, dynamic> data) async {
    await firestore.collection("arguments").add(data);
  }

  @override
  Stream<QuerySnapshot> getArguments(String debateId) {
    return firestore
        .collection("arguments")
        .where("debateId", isEqualTo: debateId)
        .orderBy("createdAt")
        .snapshots();
  }
}
