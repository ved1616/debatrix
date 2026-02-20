import '../repositories/debate_repository.dart';

class GetArguments {
  final DebateRepository repository;

  GetArguments(this.repository);

  Stream call(String debateId) {
    return repository.getArguments(debateId);
  }
}
