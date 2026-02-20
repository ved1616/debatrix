import '../../domain/repositories/debate_repository.dart';
import '../../domain/entities/debate.dart';
import '../../domain/entities/argument.dart';
import '../datasources/debate_remote_datasource.dart';

class DebateRepositoryImpl implements DebateRepository {
  final DebateRemoteDataSource remote;

  DebateRepositoryImpl(this.remote);

  @override
  Future<void> createDebate(Debate debate) async {
    await remote.createDebate({
      "title": debate.title,
      "description": debate.description,
      "createdAt": debate.createdAt,
    });
  }

  @override
  Stream getDebates() {
    return remote.getDebates();
  }

  @override
  Future<void> addArgument(Argument argument) async {
    await remote.addArgument({
      "debateId": argument.debateId,
      "content": argument.content,
      "side": argument.side,
      "parentId": argument.parentId,
      "votes": argument.votes,
      "createdAt": argument.createdAt,
    });
  }

  @override
  Stream getArguments(String debateId) {
    return remote.getArguments(debateId);
  }
}
