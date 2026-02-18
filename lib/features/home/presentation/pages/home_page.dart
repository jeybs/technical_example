import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technical_test/features/home/presentation/blocs/home_bloc.dart';
import 'package:technical_test/features/home/presentation/pages/widgets/list_loading_shimmer.dart';
import 'package:technical_test/features/home/presentation/pages/widgets/todo_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeBloc _homeBloc;

  @override
  void initState() {
    super.initState();
    _homeBloc = HomeBloc();
    _homeBloc.add(const LoadTodos());
  }

  @override
  void dispose() {
    _homeBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[50],
        automaticallyImplyLeading: false,
        elevation: 0.0,
        title: Text(
          "Home Page",
          style: TextStyle(
            fontSize: 18.0,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder(
          bloc: _homeBloc,
          builder: (BuildContext _ctx, HomeState state) {

            /// Show TODO List of TODOS are loaded from the API
            if (state is TodosLoaded) {
              return TodoList(todoList: state.todoList);
            }

            /// Show Loading shimmer indicating theres a fetching of data
            return const ListLoadingShimmer();
          },
        ),
      ),
    );
  }
}
