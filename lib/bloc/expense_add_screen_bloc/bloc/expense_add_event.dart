part of 'expense_add_bloc.dart';

@immutable
sealed class ExpenseAddEvent {}

final class ExpenseAddBackButtonClickedEvent extends ExpenseAddEvent {}
