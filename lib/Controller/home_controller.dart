import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Model/task_model.dart';
import '../Services/task_service.dart';


class HomeController extends GetxController {
  RxString selectedCategory = "".obs;
  RxInt selectedPriority = 1.obs;
  RxList<TaskModel> todos = <TaskModel>[].obs;

  final TextEditingController titleController =
  TextEditingController();

  final TextEditingController descController =
  TextEditingController();

  final TextEditingController catController =
  TextEditingController();

  final TaskService taskService = TaskService();

  @override
  void onInit() {
    super.onInit();
    fetchTodos();
  }

  Future<void> addTodo(
      String title,
      String description,
      String category,
      int priority,
      ) async {
    await taskService.createTask(
      title: title,
      description: description,
      category:category,
      priority:priority
    );

    await fetchTodos();
  }

  Future<void> updateTodo(
      String id,
      String title,
      String description,
      ) async {

    await taskService.updateTask(
      id: id,
      title: title,
      description: description,
      completed: false,
    );

    await fetchTodos();
  }


  Future<void> fetchTodos() async {

    final data =
    await taskService.getTasks();

    todos.value = data.map((e) {

      return TaskModel(
        id: e["id"].toString(),
        title: e["title"] ?? "",
        description:
        e["description"] ?? "",
        category: e["category"]??"",
        priority: e["priority"] ?? 1,
        isCompleted:
        e["completed"] ?? false,
      );

    }).toList();
  }

  Future<void> deleteTodo(String id) async {
    await taskService.deleteTask(id);
    await fetchTodos();
  }

  Future<void> toggleTask(String taskId, bool value) async {
    final index = todos.indexWhere(
          (task) => task.id == taskId,
    );

    if (index != -1) {
      todos[index] = todos[index].copyWith(
        isCompleted: value,
      );

      todos.refresh();
    }
  }

  void clearFields() {
    titleController.clear();
    descController.clear();
    catController.clear();
  }

  @override
  void onClose() {
    titleController.dispose();
    descController.dispose();
    catController.dispose();
    super.onClose();
  }
}