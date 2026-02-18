import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technical_test/features/home/data/data_source/todo_datasource_impl.dart';
import 'package:technical_test/features/home/data/models/todo_model.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  late TodoDatasourceImpl datasource;

  HomeBloc() : super(HomeInitial()) {
    datasource = TodoDatasourceImpl();

    on<LoadTodos>(_loadTodos);
  }

  Future<void> _loadTodos(LoadTodos event, Emitter<HomeState> emit) async {
    emit(const TodosLoading());

    List<TodoModel> todoList = await datasource.fetchTodoList();

    emit(TodosLoaded(todoList: todoList));
  }
}
