part of 'duel_bloc.dart';

@immutable
sealed class DuelState {}

final class DuelInitial extends DuelState {}

final class DuelLoadingState extends DuelState {}

final class DuelDataLoadedState extends DuelState {
  final Stream<List<DuelModel>> duelStream;

  DuelDataLoadedState({required this.duelStream});
}

final class DuelDetailsLoadedState extends DuelState {}

final class DuelAddScreenShowState extends DuelState {}

final class DuelErrorState extends DuelState {
  final String error;

  DuelErrorState({required this.error});
}
