import 'package:flutter/material.dart';
import 'package:mini_task_app/providers/task_provider.dart';
import 'package:mini_task_app/screens/add_edit_task_screen.dart';
import 'package:mini_task_app/screens/widget/task_tile.dart';
import 'package:provider/provider.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});
  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TaskProvider>(context, listen: false).loadTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Mini Tasks', style: TextStyle(color: Colors.white)),
        actions: [
          Consumer<TaskProvider>(
            builder: (context, provider, _) {
              if (!provider.isSelectionMode) {
                return PopupMenuButton<TaskFilter>(
                  color: Colors.white,
                  onSelected: (f) => context.read<TaskProvider>().setFilter(f),
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: TaskFilter.all,
                      child: Text('All'),
                    ),
                    const PopupMenuItem(
                      value: TaskFilter.pending,
                      child: Text('Pending'),
                    ),
                    const PopupMenuItem(
                      value: TaskFilter.completed,
                      child: Text('Completed'),
                    ),
                  ],
                  icon: const Icon(Icons.filter_list, color: Colors.white),
                );
              }
              return IconButton(
                icon: const Icon(Icons.delete, color: Colors.white),
                onPressed: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Delete Tasks"),
                        content: const Text(
                          "Are you sure you want to delete selected tasks?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text(
                              "Delete",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      );
                    },
                  );

                  if (confirm == true) {
                    await provider.deleteSelectedTasks();
                  }
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<TaskProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }
          final tasks = provider.tasks;
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks yet. Add one!'));
          }
          return ListView.separated(
            itemCount: tasks.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) => TaskTile(task: tasks[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditTaskScreen()),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
