import '../repositories/debate_repository.dart';
import '../entities/argument.dart';

class AddArgument {
  final DebateRepository repository;

  AddArgument(this.repository);

  Future<void> call(Argument argument) async {
    await repository.addArgument(argument);
  }
}
