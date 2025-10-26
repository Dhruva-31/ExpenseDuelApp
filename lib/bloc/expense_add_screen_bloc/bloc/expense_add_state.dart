part of 'expense_add_bloc.dart';

@immutable
sealed class ExpenseAddState {}

final class ExpenseAddInitial extends ExpenseAddState {}

final class ExpenseAddLoadingState extends ExpenseAddState {}

final class ExpenseAddShowDuelDetailsScreenState extends ExpenseAddState {}
