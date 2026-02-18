part of 'home_bloc.dart';

@immutable
sealed class HomeState {
  const HomeState();
}

final class HomeInitial extends HomeState {}

class TodosLoading extends HomeState {
  const TodosLoading();
}

class TodosLoaded extends HomeState {
  final List<TodoModel> todoList;

  const TodosLoaded({required this.todoList});
}
