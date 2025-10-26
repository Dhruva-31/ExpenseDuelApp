import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'expense_add_event.dart';
part 'expense_add_state.dart';

class ExpenseAddBloc extends Bloc<ExpenseAddEvent, ExpenseAddState> {
  ExpenseAddBloc() : super(ExpenseAddInitial()) {
    on<ExpenseAddBackButtonClickedEvent>(expenseAddBackButtonClickedEvent);
  }

  FutureOr<void> expenseAddBackButtonClickedEvent(
    ExpenseAddBackButtonClickedEvent event,
    Emitter<ExpenseAddState> emit,
  ) async {
    emit(ExpenseAddLoadingState());
    await Future.delayed(Duration(milliseconds: 200));
    emit(ExpenseAddShowDuelDetailsScreenState());
  }
}
