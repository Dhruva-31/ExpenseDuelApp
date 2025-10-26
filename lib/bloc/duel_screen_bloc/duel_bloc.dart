import 'dart:async';

import 'package:expense_duel_app/models/duel_model.dart';
import 'package:expense_duel_app/repository/duel_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'duel_event.dart';
part 'duel_state.dart';

class DuelBloc extends Bloc<DuelEvent, DuelState> {
  DuelBloc() : super(DuelInitial()) {
    on<DuelScreenInitialEvent>(duelScreenInitialEvent);
    on<DuelScreenAddButtonClickedEvent>(duelScreenAddButtonClickedEvent);
    on<DuelScreenDetailsButtonClickedEvent>(
      duelScreenDetailsButtonClickedEvent,
    );
  }

  FutureOr<void> duelScreenInitialEvent(
    DuelScreenInitialEvent event,
    Emitter<DuelState> emit,
  ) async {
    emit(DuelLoadingState());
    await Future.delayed(Duration(milliseconds: 200));
    try {
      final duelStream = DuelRepository().getUserDuels('You');
      emit(DuelDataLoadedState(duelStream: duelStream));
    } catch (e) {
      emit(DuelErrorState(error: e.toString()));
    }
  }

  FutureOr<void> duelScreenAddButtonClickedEvent(
    DuelScreenAddButtonClickedEvent event,
    Emitter<DuelState> emit,
  ) async {
    emit(DuelLoadingState());
    await Future.delayed(Duration(milliseconds: 200));
    emit(DuelAddScreenShowState());
  }

  FutureOr<void> duelScreenDetailsButtonClickedEvent(
    DuelScreenDetailsButtonClickedEvent event,
    Emitter<DuelState> emit,
  ) async {
    emit(DuelLoadingState());
    await Future.delayed(Duration(milliseconds: 200));
    emit(DuelDetailsLoadedState());
  }
}
