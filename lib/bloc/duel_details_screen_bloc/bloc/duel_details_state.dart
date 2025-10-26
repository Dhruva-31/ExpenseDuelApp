part of 'duel_details_bloc.dart';

@immutable
sealed class DuelDetailsState {}

final class DuelDetailsInitial extends DuelDetailsState {}

final class DuelDetailsLoadingState extends DuelDetailsState {}

final class DuelDetailsShowDuelScreenState extends DuelDetailsState {}

final class DuelDetailsShowExpenseAddScreenState extends DuelDetailsState {}
