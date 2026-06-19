import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_app/view/profile_page.dart';
import '../Controller/home_controller.dart';
import '../Controller/login_controller.dart';
import '../Utilities/BottomNavBar.dart';
import '../Utilities/category_bottom_sheet.dart';
import '../Utilities/custom_listtile.dart';
import '../Utilities/detail_screen.dart';
import '../Utilities/drawer.dart';
import '../Utilities/my_search_bar.dart';
import '../Utilities/priority_bottom_sheet.dart';

class HomePage extends GetView<HomeController> {
  HomePage({super.key});
  final LoginController loginController = Get.find<LoginController>();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color.fromRGBO(18, 18, 18, 1),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () {
          Get.dialog(
            Dialog(
              backgroundColor: const Color(0xFF2E2E2E),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Add Task",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      controller: controller.titleController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Do math homework",
                        hintStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: const Color(0xFF3A3A3A),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      controller: controller.descController,
                      style: const TextStyle(color: Colors.white),
                      maxLines: 2,
                      decoration: const InputDecoration(
                        hintText: "Description",
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [

                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.access_time,
                            color: Colors.white70,
                          ),
                        ),

                        IconButton(
                          onPressed: () async{
                            final category=await Get.bottomSheet(
                            CategoryBottomSheet(),
                            isScrollControlled: true,
                          );
                            if(category!=null)
                              {
                                controller.selectedCategory.value=category;
                              }
                            },
                          icon: const Icon(
                            Icons.local_offer_outlined,
                            color: Colors.white70,
                          ),
                        ),

                        IconButton(
                          onPressed: () async{

                            final result=await Get.bottomSheet(
                              PriorityBottomSheet(),
                              backgroundColor: const Color(0xFF2E2E2E),
                              isScrollControlled: true,
                            );
                            if(result!=null)
                              {
                                controller.selectedPriority.value=result;
                              }
                          },
                          icon: const Icon(Icons.flag_outlined , color: Colors.white,),
                        ),

                        const Spacer(),

                          IconButton(
                            onPressed: () async {
                              if (controller.titleController.text.trim().isEmpty) {
                                Get.snackbar(
                                  "Error",
                                  "Title cannot be empty",
                                );
                                return;
                              }

                              await controller.addTodo(
                                controller.titleController.text,
                                controller.descController.text,
                                controller.selectedCategory.value,
                                controller.selectedPriority.value
                              );

                              controller.clearFields();

                              Get.back();
                            },
                            icon: const Icon(
                              Icons.send,
                              color: Colors.deepPurpleAccent,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },

        child: const Icon(Icons.add),
      ),

      drawer: Drawer1(),

      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(18, 18, 18, 1),

        centerTitle: true,

        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text("Index", style: TextStyle(color: Colors.white)),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
                onTap: (){Get.to( ProfilePage(
                    name:loginController.email.value
                ));},
                child: CircleAvatar(child: Text(loginController.email.isNotEmpty
                    ? loginController.email.value[0].toUpperCase()
                    : "?",))),
          ),
        ],
      ),

      body: Obx(() {
        return SafeArea(
          child: Column(
            children: [

              MySearchBar(),

              Expanded(
                child: controller.todos.isEmpty
                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 270,
                        width: 270,
                        child: Image.asset(
                          "assets/Home.png",
                        ),
                      ),

                      const Text(
                        "What do you want to do today?",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),

                      const Text(
                        "Tap + to add your tasks",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  itemCount: controller.todos.length,
                  itemBuilder: (context, index) {

                    final todo =
                    controller.todos[index];

                    return Padding(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),

                      child: InkWell(
                        onTap: () {
                          Get.to(
                                () => DetailScreen(
                              task: todo,
                            ),
                          );
                        },

                        child: CustomListTile(
                          title: todo.title,
                          description:
                          todo.description,
                          category:
                          todo.category,
                          initialDone:
                          todo.isCompleted,
                          priority: todo.priority,

                          onChanged:
                              (value) async {
                            await controller
                                .toggleTask(
                              todo.id,
                              value ?? false,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }),

      bottomNavigationBar: BottomNavBar(),
    );
  }
}
