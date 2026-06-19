import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_app/Utilities/text_with_box.dart';
import '../Controller/home_controller.dart';
import '../Model/task_model.dart';
class DetailScreen extends StatelessWidget {
  const DetailScreen({
    super.key,
    required this.task,
  });

  final TaskModel task;

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: const Color.fromRGBO(18, 18, 18, 1),

      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(54, 54, 54, 1),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.only(
          left: 45,
          top: 45,
          right: 20,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                    ),
                  ),
                ),

                IconButton(
                  icon: const Icon(
                    Icons.edit,
                    color: Colors.white,
                  ),

                  onPressed: () {
                    controller.titleController.text =
                        task.title;

                    controller.descController.text =
                        task.description;

                    Get.dialog(
                      AlertDialog(
                        backgroundColor:
                        const Color.fromRGBO(
                            54, 54, 54, 1),

                        content: SizedBox(
                          height: 220,

                          child: Column(
                            children: [
                              const Align(
                                alignment:
                                Alignment.centerLeft,
                                child: Text(
                                  "Update Task",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 10),

                              TextField(
                                controller:
                                controller.titleController,
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                                decoration:
                                const InputDecoration(
                                  hintText:
                                  "Updated Title",
                                ),
                              ),

                              const SizedBox(height: 10),

                              TextField(
                                controller:
                                controller.descController,
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                                decoration:
                                const InputDecoration(
                                  hintText:
                                  "Updated Description",
                                ),
                              ),
                            ],
                          ),
                        ),

                        actions: [
                          TextButton(
                            onPressed: () {
                              controller.clearFields();
                              Get.back();
                            },

                            child: const Text(
                              "Cancel",
                            ),
                          ),

                          TextButton(
                            onPressed: () async {
                              await controller.updateTodo(
                                task.id,
                                controller
                                    .titleController.text,
                                controller
                                    .descController.text,
                              );

                              controller.clearFields();

                              Get.back();
                              Get.back();
                            },

                            child: const Text(
                              "Update",
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            Text(
              task.description,
              style: const TextStyle(
                color: Color.fromRGBO(
                  106,
                  106,
                  106,
                  1,
                ),
              ),
            ),

            const SizedBox(height: 40),

            const TextWithBox(
              outText: "Task Time:",
              inText: "Text",
            ),

            const SizedBox(height: 30),

            TextWithBox(
              outText: "Task Category:",
              inText: task.category,
            ),

            const SizedBox(height: 30),

            InkWell(
              onTap: () async {
                await controller.deleteTodo(task.id);

                Get.back();
              },

              child: Row(
                children: [
                  const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),

                  const SizedBox(width: 5),

                  InkWell(
                    onTap:() async{
                      await controller.deleteTodo(task.id);
                      Get.back();

                    },
                    child: const Text(
                      "Delete Task",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}