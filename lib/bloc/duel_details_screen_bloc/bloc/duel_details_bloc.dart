import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'duel_details_event.dart';
part 'duel_details_state.dart';

class DuelDetailsBloc extends Bloc<DuelDetailsEvent, DuelDetailsState> {
  DuelDetailsBloc() : super(DuelDetailsInitial()) {
    on<DuelDetailsScreenBackNavigationEvent>(
      duelDetailsScreenBackNavigationEvent,
    );
    on<DuelDetailsScreenFloatingActionButtonClickedEvent>(
      duelDetailsScreenFloatingActionButtonClickedEvent,
    );
  }

  FutureOr<void> duelDetailsScreenBackNavigationEvent(
    DuelDetailsScreenBackNavigationEvent event,
    Emitter<DuelDetailsState> emit,
  ) async {
    emit(DuelDetailsLoadingState());
    await Future.delayed(Duration(milliseconds: 200));
    emit(DuelDetailsShowDuelScreenState());
  }

  FutureOr<void> duelDetailsScreenFloatingActionButtonClickedEvent(
    DuelDetailsScreenFloatingActionButtonClickedEvent event,
    Emitter<DuelDetailsState> emit,
  ) async {
    emit(DuelDetailsLoadingState());
    await Future.delayed(Duration(milliseconds: 200));
    emit(DuelDetailsShowExpenseAddScreenState());
  }
}
