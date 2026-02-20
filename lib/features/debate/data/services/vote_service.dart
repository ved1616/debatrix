import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VoteService {
  static Future<void> voteArgument({
    required String argumentId,
    required String debateId,
    required String argumentOwnerId,
    required String voteType,
  }) async {
    final user = FirebaseAuth.instance.currentUser!;
    final voteId = "${user.uid}_$argumentId";

    final voteRef =
    FirebaseFirestore.instance.collection("votes").doc(voteId);

    final argumentRef =
    FirebaseFirestore.instance.collection("arguments").doc(argumentId);

    final userRef =
    FirebaseFirestore.instance.collection("users").doc(argumentOwnerId);

    await FirebaseFirestore.instance.runTransaction((tx) async {
      final voteSnapshot = await tx.get(voteRef);

      if (!voteSnapshot.exists) {
        tx.set(voteRef, {
          "userId": user.uid,
          "argumentId": argumentId,
          "debateId": debateId,
          "voteType": voteType,
          "createdAt": Timestamp.now(),
        });

        tx.update(argumentRef, {
          "votes": FieldValue.increment(1),
        });

        tx.update(userRef, {
          "reputation": FieldValue.increment(5),
        });
      }
    });
  }
}
