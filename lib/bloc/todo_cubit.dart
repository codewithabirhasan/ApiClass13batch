import 'package:api_class_bloc/bloc/todo_state.dart';
import 'package:api_class_bloc/core/base_url.dart';
import 'package:api_class_bloc/model/todo_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoInitial());

  Future fetchTododata() async {
    emit(TodoLoading());

    try {
      final response = await http.get(Uri.parse("$BASEURL/todos"));

      if (response.statusCode == 200) {
        var data = todoModelFromJson(response.body);
        emit(TodoLoaded(data));
      }
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }
}
