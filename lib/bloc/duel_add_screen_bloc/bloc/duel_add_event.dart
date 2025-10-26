part of 'duel_add_bloc.dart';

@immutable
sealed class DuelAddEvent {}

final class DuelAddBackButtonClickedEvent extends DuelAddEvent {}

final class DuelAddScreenAddButtonClickedEvent extends DuelAddEvent {}

final class DuelAddScreenStartDuelButtonCLickedEvent extends DuelAddEvent {
  final TextEditingController nameController;
  final TextEditingController budgetController;
  final TextEditingController durationController;
  final TextEditingController emailController;

  DuelAddScreenStartDuelButtonCLickedEvent({
    required this.nameController,
    required this.budgetController,
    required this.durationController,
    required this.emailController,
  });
}
