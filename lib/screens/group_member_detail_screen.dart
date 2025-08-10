import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';
import 'package:spms_app/components/projects/task_card.dart';
import 'package:spms_app/components/projects/projects_card.dart';
import 'package:spms_app/components/members/add_member.dart';
import 'package:intl/intl.dart';

class GroupMemberDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> member;

  const GroupMemberDetailsScreen({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    // Sample data - replace with actual member data
    final List<Map<String, String>> memberTasks = [
      {'name': 'UI Design', 'project': 'SDA', 'task': 'Due Tomorrow'},
      {'name': 'API Integration', 'project': 'BPE', 'task': 'In Progress'},
    ];

    final List<String> memberProjects = ['SDA', 'BPE', 'DBS'];

    final _emailController = TextEditingController();

    return Scaffold(
      backgroundColor: SPMSTheme.primaryBackground,
      appBar: AppBar(
        backgroundColor: SPMSTheme.surfaceColor,
        elevation: 0,
        foregroundColor: SPMSTheme.onSurfaceColor,
        title: Text(
          member['name'] ?? 'Member Details',
          style: SPMSTheme.headingMedium,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(SPMSTheme.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Member Profile Section
              Container(
                decoration: SPMSTheme.accentCardDecoration(SPMSTheme.membersAccent),
                padding: const EdgeInsets.all(SPMSTheme.spacingM),
                child: Row(
                  children: [
                    // Avatar
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: SPMSTheme.membersAccent.withOpacity(0.2),
                      child: Text(
                        member['name']?[0] ?? '?',
                        style: SPMSTheme.headingMedium.copyWith(
                          color: SPMSTheme.membersAccent,
                        ),
                      ),
                    ),
                    const SizedBox(width: SPMSTheme.spacingM),
                    
                    // Member Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            member['name'] ?? 'Unknown Member',
                            style: SPMSTheme.headingMedium,
                          ),
                          const SizedBox(height: SPMSTheme.spacingS),
                          Text(
                            'Joined ${DateFormat('MMM y').format(DateTime.now())}',
                            style: SPMSTheme.bodySmall.copyWith(
                              color: SPMSTheme.subtleText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: SPMSTheme.spacingXL),

              // Quick Stats
              Row(
                children: [
                  _buildStatCard(
                    memberProjects.length.toString(),
                    'Projects',
                    SPMSTheme.projectsAccent,
                  ),
                  const SizedBox(width: SPMSTheme.spacingM),
                  _buildStatCard(
                    memberTasks.length.toString(),
                    'Active Tasks',
                    SPMSTheme.todaysWorkAccent,
                  ),
                ],
              ),
              const SizedBox(height: SPMSTheme.spacingXL),

              // Projects Section
              Text(
                "Projects",
                style: SPMSTheme.headingMedium,
              ),
              const SizedBox(height: SPMSTheme.spacingS),
              Text(
                "Projects this member is involved in",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
              const SizedBox(height: SPMSTheme.spacingM),
              ProjectsCard(
                accentColor: SPMSTheme.projectsAccent,
              ),
              const SizedBox(height: SPMSTheme.spacingXL),

              // Tasks Section
              Text(
                "Tasks",
                style: SPMSTheme.headingMedium,
              ),
              const SizedBox(height: SPMSTheme.spacingS),
              Text(
                "Tasks assigned to this member",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
              const SizedBox(height: SPMSTheme.spacingM),
              Column(
                children: memberTasks.map((task) => TaskCard(
                  taskName: task['name'] ?? '',
                  assignedTo: task['project'] ?? '',
                  dueDate: task['task'] ?? '',
                )).toList(),
              ),
              const SizedBox(height: SPMSTheme.spacingXL),

              _buildAddButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label, Color accentColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(SPMSTheme.spacingM),
        decoration: BoxDecoration(
          color: accentColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: accentColor.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: SPMSTheme.headingMedium.copyWith(
                color: accentColor,
              ),
            ),
            const SizedBox(height: SPMSTheme.spacingS),
            Text(
              label,
              style: SPMSTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddButton(BuildContext context) {
    final TextEditingController emailController = TextEditingController();

    return ElevatedButton.icon(
      icon: Icon(
        Icons.add,
        color: Colors.white,
        size: 16,
      ),
      label: Text(
        "New",
        style: SPMSTheme.bodySmall.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: SPMSTheme.membersAccent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: SPMSTheme.spacingM,
          vertical: SPMSTheme.spacingS,
        ),
      ),
      onPressed: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              backgroundColor: SPMSTheme.primaryBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              content: AddMemberForm(
                emailController: emailController,
                onAddPressed: () {
                  Navigator.pop(context);
                },
              ),
            );
          },
        );
      },
    );
  }
}