part of 'duel_add_bloc.dart';

@immutable
sealed class DuelAddState {}

final class DuelAddInitial extends DuelAddState {}

final class DuelAddLoadingState extends DuelAddState {}

final class DuelAddedSuccesState extends DuelAddState {}

final class DuelAddShowDuelScreenState extends DuelAddState {}

final class DuelAddErrorState extends DuelAddState {
  final String error;

  DuelAddErrorState({required this.error});
}
