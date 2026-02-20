import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../data/models/debate_model.dart';
import '../../data/models/argument_model.dart';
import '../providers/argument_provider.dart';
import '../widgets/argument_tree_widget.dart';

class DebateDetailScreen extends ConsumerStatefulWidget {
  final DebateModel debate;

  const DebateDetailScreen({super.key, required this.debate});

  @override
  ConsumerState<DebateDetailScreen> createState() =>
      _DebateDetailScreenState();
}

class _DebateDetailScreenState
    extends ConsumerState<DebateDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  final controller = TextEditingController();
  String selectedSide = "support";
  String sortType = "latest";

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }
  Future<void> postArgument() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      debugPrint("Write blocked: User not authenticated");
      return;
    }

    try {
      final argumentRef =
      FirebaseFirestore.instance.collection("arguments").doc();

      await argumentRef.set({
        "id": argumentRef.id,
        "debateId": widget.debate.id,
        "content": text,
        "side": selectedSide,
        "parentId": null,
        "votes": 0,
        "userId": user.uid,
        "createdAt": Timestamp.now(),
      });

      controller.clear();
      debugPrint("Argument posted successfully");
    } catch (e) {
      debugPrint("Firestore write error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final arguments =
    ref.watch(argumentStreamProvider(widget.debate.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.debate.title),
      ),
      body: Column(
        children: [
          buildWinnerBar(arguments),
          buildSortDropdown(),
          TabBar(
            controller: tabController,
            tabs: const [
              Tab(text: "Support"),
              Tab(text: "Oppose"),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                buildArgumentList(arguments, "support"),
                buildArgumentList(arguments, "oppose"),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: buildInputArea(),
    );
  }

  Widget buildWinnerBar(
      AsyncValue<List<ArgumentModel>> arguments) {
    return arguments.when(
      data: (list) {
        int support = 0;
        int oppose = 0;

        for (var arg in list) {
          if (arg.side == "support") support++;
          if (arg.side == "oppose") oppose++;
        }

        final total = support + oppose;
        final supportPercent =
        total == 0 ? 0.5 : support / total;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: supportPercent,
                  minHeight: 10,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text("Support: $support"),
                  Text("Oppose: $oppose"),
                ],
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox(),
      error: (_, __) => const SizedBox(),
    );
  }

  Widget buildSortDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          DropdownButton<String>(
            value: sortType,
            items: const [
              DropdownMenuItem(
                value: "latest",
                child: Text("Latest"),
              ),
              DropdownMenuItem(
                value: "top",
                child: Text("Top Voted"),
              ),
            ],
            onChanged: (value) {
              setState(() {
                sortType = value!;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget buildArgumentList(
      AsyncValue<List<ArgumentModel>> arguments,
      String side) {
    return arguments.when(
      data: (list) {
        var filtered =
        list.where((a) => a.side == side).toList();

        if (sortType == "top") {
          filtered.sort(
                  (a, b) => b.votes.compareTo(a.votes));
        }

        if (filtered.isEmpty) {
          return const Center(
              child: Text("No arguments yet"));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child:
          ArgumentTreeWidget(arguments: filtered),
        );
      },
      loading: () =>
      const Center(child: CircularProgressIndicator()),
      error: (e, _) =>
          Center(child: Text("Error: $e")),
    );
  }

  Widget buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Add your argument...",
              ),
            ),
          ),
          DropdownButton<String>(
            value: selectedSide,
            items: const [
              DropdownMenuItem(
                value: "support",
                child: Text("Support"),
              ),
              DropdownMenuItem(
                value: "oppose",
                child: Text("Oppose"),
              ),
            ],
            onChanged: (value) {
              setState(() {
                selectedSide = value!;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: postArgument,
          ),
        ],
      ),
    );
  }
}
