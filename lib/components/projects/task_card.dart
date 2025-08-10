import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';

class TaskCard extends StatelessWidget {
  final String taskName;
  final String assignedTo;
  final String dueDate;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const TaskCard({
    super.key,
    required this.taskName,
    required this.assignedTo,
    required this.dueDate,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SPMSTheme.accentCardDecoration(SPMSTheme.projectsAccent),
      margin: const EdgeInsets.only(bottom: SPMSTheme.spacingM),
      child: Padding(
        padding: const EdgeInsets.all(SPMSTheme.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    taskName,
                    style: SPMSTheme.headingSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (onEdit != null || onDelete != null)
                  Row(
                    children: [
                      if (onEdit != null)
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          onPressed: onEdit,
                          color: SPMSTheme.projectsAccent,
                        ),
                      if (onDelete != null)
                        IconButton(
                          icon: const Icon(Icons.delete_outline, size: 20),
                          onPressed: onDelete,
                          color: SPMSTheme.error,
                        ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: SPMSTheme.spacingS),
            Row(
              children: [
                const Icon(Icons.person_outline, size: 16),
                const SizedBox(width: SPMSTheme.spacingS),
                Text(
                  assignedTo,
                  style: SPMSTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: SPMSTheme.spacingS),
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 16),
                const SizedBox(width: SPMSTheme.spacingS),
                Text(
                  dueDate,
                  style: SPMSTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}