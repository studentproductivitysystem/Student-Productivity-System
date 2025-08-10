import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';
import 'package:spms_app/components/projects/task_card.dart';
import 'package:spms_app/components/projects/add_task_dialog.dart';
import 'package:intl/intl.dart';

class ProjectDetailScreen extends StatefulWidget {
  final Map<String, dynamic> project;

  const ProjectDetailScreen({super.key, required this.project});

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  final List<String> members = ['Shadab', 'Sajid', 'Husnain'];
  List<Map<String, String>> tasks = [
    {'name': 'First Job', 'givenTo': 'Shadab', 'date': 'Feb 1, 2025'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: SPMSTheme.surfaceColor,
        elevation: 0,
        foregroundColor: SPMSTheme.onSurfaceColor,
        title: Text(
          widget.project['title'],
          style: SPMSTheme.headingMedium,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit project details clicked!')),
              );
            },
          ),
        ],
      ),
      backgroundColor: SPMSTheme.primaryBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(SPMSTheme.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Project Header Card
              Container(
                decoration: SPMSTheme.accentCardDecoration(SPMSTheme.projectsAccent),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Project Image
                    Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: SPMSTheme.projectsAccent.withOpacity(0.1),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.network(
                          widget.project['imageUrl'],
                          fit: BoxFit.contain,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(SPMSTheme.spacingM),
                      child: Text(
                        "${widget.project['title']} - Software Design & Architecture",
                        style: SPMSTheme.headingSmall,
                      ),
                    ),
                    _buildDetailRow("Title", widget.project['title']),
                    _buildDetailRow("Start Date", widget.project['startDate']),
                    _buildStatusRow("Status", widget.project['status']),
                    _buildDetailRow("End Date", widget.project['endDate']),
                  ],
                ),
              ),
              const SizedBox(height: SPMSTheme.spacingXL),

              // Members Section
              _buildMembersCard(),

              const SizedBox(height: SPMSTheme.spacingXL),

              // Tasks Section
              _buildTasksSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: SPMSTheme.spacingM, left: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: SPMSTheme.labelMedium,
            ),
          ),
          const SizedBox(width: SPMSTheme.spacingS),
          Expanded(
            child: Text(
              value,
              style: SPMSTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusRow(String label, String status) {
    Color statusColor = SPMSTheme.todaysWorkAccent;
    Color statusBgColor = SPMSTheme.todaysWorkAccent.withOpacity(0.1);
    
    switch (status.toLowerCase()) {
      case 'completed':
        statusColor = SPMSTheme.success;
        statusBgColor = SPMSTheme.success.withOpacity(0.1);
        break;
      case 'planning':
        statusColor = SPMSTheme.subtleText;
        statusBgColor = SPMSTheme.subtleText.withOpacity(0.1);
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: SPMSTheme.spacingM, left: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: SPMSTheme.labelMedium,
            ),
          ),
          const SizedBox(width: SPMSTheme.spacingS),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: SPMSTheme.spacingS,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: statusBgColor,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              status,
              style: SPMSTheme.bodySmall.copyWith(
                color: statusColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMembersCard() {
    return Container(
      decoration: SPMSTheme.accentCardDecoration(SPMSTheme.projectsAccent),
      child: Padding(
        padding: const EdgeInsets.all(SPMSTheme.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Members",
                  style: SPMSTheme.headingSmall,
                ),
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Edit members clicked!')),
                    );
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: SPMSTheme.projectsAccent,
                  ),
                  child: Text(
                    "Edit",
                    style: SPMSTheme.labelMedium.copyWith(
                      color: SPMSTheme.projectsAccent,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: SPMSTheme.spacingS),
            ...members.map((member) => Padding(
              padding: const EdgeInsets.symmetric(vertical: SPMSTheme.spacingS),
              child: Text(
                member,
                style: SPMSTheme.bodyMedium,
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildTasksSection() {
    return Container(
      decoration: SPMSTheme.accentCardDecoration(SPMSTheme.projectsAccent),
      child: Padding(
        padding: const EdgeInsets.all(SPMSTheme.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Tasks",
                  style: SPMSTheme.headingSmall,
                ),
                OutlinedButton.icon(
                  onPressed: () => _showAddTaskDialog(),
                  icon: const Icon(Icons.add),
                  label: const Text("Add Task"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: SPMSTheme.projectsAccent,
                    side: BorderSide(color: SPMSTheme.projectsAccent),
                  ),
                ),
              ],
            ),
            const SizedBox(height: SPMSTheme.spacingS),
            ...tasks.map((task) => TaskCard(
              taskName: task['name'] ?? '',
              assignedTo: task['givenTo'] ?? '',
              dueDate: task['date'] ?? '',
              onEdit: () => _editTask(task),
              onDelete: () => _deleteTask(task),
            )),
          ],
        ),
      ),
    );
  }

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) => AddTaskDialog(
        projectMembers: members,
        onSubmit: (newTask) {
          final formattedDate = DateFormat('MMM d, y').format(
            DateTime.parse(newTask['dueDate']),
          );
          setState(() {
            tasks.add({
              'name': newTask['name'],
              'givenTo': (newTask['assignedTo'] as List<dynamic>).join(', '),
              'date': formattedDate,
            });
          });
        },
      ),
    );
  }

  void _editTask(Map<String, String> task) {
    // Implement edit functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Edit task functionality will be implemented')),
    );
  }

  void _deleteTask(Map<String, String> task) {
    setState(() {
      tasks.remove(task);
    });
  }
}