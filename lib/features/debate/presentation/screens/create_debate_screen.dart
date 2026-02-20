import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CreateDebateScreen extends StatefulWidget {
  const CreateDebateScreen({super.key});

  @override
  State<CreateDebateScreen> createState() =>
      _CreateDebateScreenState();
}

class _CreateDebateScreenState
    extends State<CreateDebateScreen> {
  final title = TextEditingController();
  final desc = TextEditingController();

  Future<void> createDebate() async {
    await FirebaseFirestore.instance.collection("debates").add({
      "title": title.text.trim(),
      "description": desc.text.trim(),
      "createdAt": Timestamp.now(),
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Debate")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: title,
                decoration:
                const InputDecoration(labelText: "Title")),
            const SizedBox(height: 12),
            TextField(controller: desc,
                decoration:
                const InputDecoration(labelText: "Description")),
            const SizedBox(height: 20),
            FilledButton(
                onPressed: createDebate,
                child: const Text("Create"))
          ],
        ),
      ),
    );
  }
}
