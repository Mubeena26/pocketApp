import 'package:flutter/material.dart';
import 'package:pocket_task_project/view_model/task_view_model.dart';
import 'package:provider/provider.dart';
import 'package:pocket_task_project/utils/colors.dart';
import 'package:pocket_task_project/view/widgets/search_task.dart';
import '../widgets/add_task_field.dart';
import '../widgets/filter_chips.dart';
import '../widgets/task_item.dart';
import '../widgets/progress_header.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TaskViewModel>(context, listen: false).loadTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<TaskViewModel>(context);
    final completed = vm.tasks.where((t) => t.done).length;
    final total = vm.tasks.length;

    return Scaffold(
      backgroundColor: PColors.bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Header with progress
              ProgressHeader(completed: completed, total: total),
              const SizedBox(height: 24),

              // ✅ Add Task
              AddTaskField(
                controller: _controller,
                onAdd: () {
                  // ✅ Validate before adding
                  vm.validateTask(_controller.text);

                  if (vm.errorMessage == null) {
                    vm.addTask(_controller.text);
                    _controller.clear();
                  }
                },
              ),

              const SizedBox(height: 16),

              // ✅ Search Box
              SearchBox(
                onChanged: (value) {
                  vm.setSearchQuery(value);
                },
              ),
              const SizedBox(height: 16),

              // ✅ Filter Chips
              FilterChips(
                selected: vm.filter.name, // all / active / done
                onSelected: (val) {
                  if (val == "All") vm.setFilter(TaskFilter.all);
                  if (val == "Active") vm.setFilter(TaskFilter.active);
                  if (val == "Done") vm.setFilter(TaskFilter.done);
                },
              ),
              const SizedBox(height: 16),

              // ✅ Task List
              Expanded(
                child: vm.tasks.isEmpty
                    ? const Center(
                        child: Text(
                          "No tasks yet!",
                          style: TextStyle(color: Colors.white70),
                        ),
                      )
                    : ListView.builder(
                        itemCount: vm.tasks.length,
                        itemBuilder: (_, i) {
                          final task = vm.tasks[i];

                          return Dismissible(
                            key: ValueKey(task.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              color: Colors.red,
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: const Icon(
                                Icons.delete,
                                color: Colors.white,
                              ),
                            ),
                            onDismissed: (_) {
                              final deletedTask = task;
                              vm.deleteTask(task.id);

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Task deleted"),
                                  action: SnackBarAction(
                                    label: "UNDO",
                                    onPressed: () {
                                      vm.addTask(deletedTask.title);
                                    },
                                  ),
                                ),
                              );
                            },
                            child: TaskItem(
                              title: task.title,
                              done: task.done,
                              onToggle: () {
                                vm.toggleTask(task.id);

                                // show snackbar with undo
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      task.done
                                          ? "Marked as active"
                                          : "Marked as done",
                                    ),
                                    action: SnackBarAction(
                                      label: "UNDO",
                                      onPressed: () {
                                        vm.toggleTask(task.id); // undo toggle
                                      },
                                    ),
                                  ),
                                );
                              },
                              onDelete: () {
                                final deletedTask = task;
                                vm.deleteTask(task.id);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Task deleted"),
                                    action: SnackBarAction(
                                      label: "UNDO",
                                      onPressed: () {
                                        vm.addTask(deletedTask.title);
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
