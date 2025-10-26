import 'dart:async';

import 'package:expense_duel_app/models/duel_model.dart';
import 'package:expense_duel_app/repository/duel_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'duel_add_event.dart';
part 'duel_add_state.dart';

class DuelAddBloc extends Bloc<DuelAddEvent, DuelAddState> {
  DuelAddBloc() : super(DuelAddInitial()) {
    on<DuelAddScreenStartDuelButtonCLickedEvent>(
      duelAddScreenStartDuelButtonCLickedEvent,
    );
    on<DuelAddBackButtonClickedEvent>(duelAddBackButtonClickedEvent);
  }

  FutureOr<void> duelAddScreenStartDuelButtonCLickedEvent(
    DuelAddScreenStartDuelButtonCLickedEvent event,
    Emitter<DuelAddState> emit,
  ) {
    emit(DuelAddLoadingState());
    try {
      if (event.nameController.text.isEmpty ||
          event.budgetController.text.isEmpty ||
          event.durationController.text.isEmpty ||
          event.emailController.text.isEmpty) {
        emit(
          DuelAddErrorState(
            error: 'Fields were empty\nPlease fill all the fields',
          ),
        );
        return null;
      }
      if (num.tryParse(event.budgetController.text) == null) {
        emit(DuelAddErrorState(error: 'Budget Should be a number!'));
        return null;
      }
      if (int.tryParse(event.durationController.text) == null) {
        emit(DuelAddErrorState(error: 'Duration Should be a integer!'));
        return null;
      }

      final duelModel = DuelModel(
        title: event.nameController.text,
        totalBudget: event.budgetController.text,
        startDate: DateTime.now(),
        duration: int.parse(event.durationController.text),
        endDate: DateTime.now().add(
          Duration(days: int.parse(event.durationController.text)),
        ),
      );
      DuelRepository().createDuel(duelModel);
      emit(DuelAddedSuccesState());
    } catch (e) {
      emit(DuelAddErrorState(error: e.toString()));
    }
  }

  FutureOr<void> duelAddBackButtonClickedEvent(
    DuelAddBackButtonClickedEvent event,
    Emitter<DuelAddState> emit,
  ) {
    emit(DuelAddLoadingState());
    emit(DuelAddShowDuelScreenState());
  }
}
