class Argument {
  final String debateId;
  final String content;
  final String side;
  final String? parentId;
  final int votes;
  final DateTime createdAt;

  Argument({
    required this.debateId,
    required this.content,
    required this.side,
    this.parentId,
    required this.votes,
    required this.createdAt,
  });
}
