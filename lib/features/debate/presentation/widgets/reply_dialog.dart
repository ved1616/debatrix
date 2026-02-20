import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ReplyDialog extends StatefulWidget {
  final String parentId;
  final String debateId;

  const ReplyDialog({
    super.key,
    required this.parentId,
    required this.debateId,
  });

  @override
  State<ReplyDialog> createState() =>
      _ReplyDialogState();
}

class _ReplyDialogState extends State<ReplyDialog> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Reply"),
      content: TextField(
        controller: controller,
        decoration:
        const InputDecoration(hintText: "Your reply"),
      ),
      actions: [
        TextButton(
          onPressed: () async {
            final user =
                FirebaseAuth.instance.currentUser;
            if (user == null) return;

            await FirebaseFirestore.instance
                .collection("arguments")
                .add({
              "debateId": widget.debateId,
              "content":
              controller.text.trim(),
              "side": "support",
              "parentId": widget.parentId,
              "userId": user.uid,
              "votes": 0,
              "createdAt": Timestamp.now(),
            });

            Navigator.pop(context);
          },
          child: const Text("Post"),
        ),
      ],
    );
  }
}
