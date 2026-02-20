import '../entities/debate.dart';
import '../entities/argument.dart';

abstract class DebateRepository {
  Future<void> createDebate(Debate debate);
  Stream getDebates();
  Future<void> addArgument(Argument argument);
  Stream getArguments(String debateId);
}
