import 'package:get/get.dart';
import 'package:getxstate/models/todo_model.dart';

class TodoController extends GetxController {
  var todos = <TodoModel>[].obs;

  void addTodo(String title, String dec) {
    todos.add(TodoModel(title: title, dec: dec, isDone: false));
  }

  void removeTodo(String title, String dec) { 
  }

  void toggleDone(int index) {
    todos[index].isDone = !todos[index].isDone;
    todos.refresh();
  }
}
