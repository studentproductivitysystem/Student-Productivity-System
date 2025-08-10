import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';

class TasksCard extends StatelessWidget {
  final List<Map<String, String>> tasks;

  const TasksCard({Key? key, required this.tasks}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SPMSTheme.accentCardDecoration(SPMSTheme.projectsAccent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with projects accent color
          Container(
            padding: EdgeInsets.all(SPMSTheme.spacingM),
            decoration: BoxDecoration(
              color: SPMSTheme.projectsAccent.withOpacity(0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(SPMSTheme.spacingS),
                  decoration: BoxDecoration(
                    color: SPMSTheme.projectsAccent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.task_outlined,
                    color: SPMSTheme.projectsAccent,
                    size: 24,
                  ),
                ),
                SizedBox(width: SPMSTheme.spacingM),
                Text(
                  "Team Tasks",
                  style: SPMSTheme.headingMedium,
                ),
              ],
            ),
          ),
          
          // Tasks list
          Padding(
            padding: EdgeInsets.all(SPMSTheme.spacingM),
            child: Column(
              children: [
                // Table Header
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        "Name",
                        style: SPMSTheme.labelLarge,
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        "Project",
                        style: SPMSTheme.labelLarge,
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Text(
                        "Task",
                        style: SPMSTheme.labelLarge,
                      ),
                    ),
                  ],
                ),
                Divider(height: SPMSTheme.spacingL, color: SPMSTheme.dividerColor),

                // Task Rows
                ...tasks.map((task) => Padding(
                  padding: EdgeInsets.symmetric(vertical: SPMSTheme.spacingS),
                  child: Row(
                    children: [
                      // Name Column
                      Expanded(
                        flex: 3,
                        child: Text(
                          task['name'] ?? '',
                          style: SPMSTheme.bodyMedium,
                        ),
                      ),
                      
                      // Project Column
                      Expanded(
                        flex: 3,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: SPMSTheme.spacingS,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: SPMSTheme.projectsAccent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            task['project'] ?? '',
                            style: SPMSTheme.bodySmall.copyWith(
                              color: SPMSTheme.projectsAccent,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      
                      // Task Column
                      Expanded(
                        flex: 4,
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              margin: EdgeInsets.only(right: SPMSTheme.spacingS),
                              decoration: BoxDecoration(
                                color: (task['task']?.toLowerCase() == 'no due')
                                    ? SPMSTheme.error
                                    : SPMSTheme.success,
                                shape: BoxShape.circle,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                task['task'] ?? '',
                                style: SPMSTheme.bodyMedium.copyWith(
                                  color: (task['task']?.toLowerCase() == 'no due')
                                      ? SPMSTheme.error
                                      : SPMSTheme.onSurfaceColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )),

                // View all button
                SizedBox(height: SPMSTheme.spacingM),
                Center(
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "View All Tasks",
                      style: SPMSTheme.bodyMedium.copyWith(
                        color: SPMSTheme.projectsAccent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}