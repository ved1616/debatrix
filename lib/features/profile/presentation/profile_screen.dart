import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(radius: 40),
            const SizedBox(height: 12),
            Text(user?.email ?? "Guest"),
            const SizedBox(height: 20),
            FilledButton(
                onPressed: () =>
                    FirebaseAuth.instance.signOut(),
                child: const Text("Logout"))
          ],
        ),
      ),
    );
  }
}
