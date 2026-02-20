import '../repositories/debate_repository.dart';
import '../entities/debate.dart';

class CreateDebate {
  final DebateRepository repository;

  CreateDebate(this.repository);

  Future<void> call(Debate debate) async {
    await repository.createDebate(debate);
  }
}
