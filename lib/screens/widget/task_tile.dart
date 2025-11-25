import 'package:flutter/material.dart';
import 'package:mini_task_app/models/task.dart';
import 'package:mini_task_app/providers/task_provider.dart';
import 'package:mini_task_app/screens/add_edit_task_screen.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  const TaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TaskProvider>();

    return Container(
      color: provider.selectedTaskIds.contains(task.id)
          ? Colors.grey.shade300
          : null,
      child: ListTile(
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (_) => provider.toggleCompletion(task),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: task.description != null && task.description!.isNotEmpty
            ? Text(
                task.description!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : null,
        trailing: Text(
          task.dueDate != null ? DateFormat.yMd().format(task.dueDate!) : '',
        ),

        onLongPress: () => provider.toggleSelection(task),

        onTap: () {
          if (provider.isSelectionMode) {
            provider.toggleSelection(task);
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AddEditTaskScreen(task: task)),
            );
          }
        },
      ),
    );
  }
}
