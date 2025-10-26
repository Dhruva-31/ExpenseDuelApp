part of 'duel_bloc.dart';

@immutable
sealed class DuelEvent {}

final class DuelScreenInitialEvent extends DuelEvent {}

final class DuelScreenAddButtonClickedEvent extends DuelEvent {}

final class DuelScreenDetailsButtonClickedEvent extends DuelEvent {}
