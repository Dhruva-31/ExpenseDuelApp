part of 'duel_details_bloc.dart';

@immutable
sealed class DuelDetailsEvent {}

final class DuelDetailsScreenFloatingActionButtonClickedEvent
    extends DuelDetailsEvent {}

final class DuelDetailsScreenViewAllClickedEvent extends DuelDetailsEvent {}

final class DuelDetailsScreenBackNavigationEvent extends DuelDetailsEvent {}
