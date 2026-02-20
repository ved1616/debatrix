import '../repositories/debate_repository.dart';

class GetDebates {
  final DebateRepository repository;

  GetDebates(this.repository);

  Stream call() {
    return repository.getDebates();
  }
}
