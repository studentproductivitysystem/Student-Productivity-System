import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';
import 'package:spms_app/components/subjects/add_assignment_dialog.dart';
import 'package:spms_app/components/subjects/add_note_screen.dart';

class SubjectDetailScreen extends StatelessWidget {
  final Map<String, dynamic> subject;

  SubjectDetailScreen({required this.subject});

  final List<String> lectures = ["UML Fundamentals", "Object Design"];
  final List<Map<String, String>> assignments = [
    {'name': 'Assignment 3', 'due': '19 Nov'},
  ];
  final List<String> notes = ["UML", "Component Diagram"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: SPMSTheme.surfaceColor,
        elevation: 0,
        foregroundColor: SPMSTheme.onSurfaceColor,
        title: Text(
          subject['title'].split(' - ')[0],
          style: SPMSTheme.headingMedium,
        ),
      ),
      backgroundColor: SPMSTheme.primaryBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(SPMSTheme.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Subject Header Card
              Container(
                decoration: SPMSTheme.accentCardDecoration(SPMSTheme.subjectsAccent),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Image
                    Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: SPMSTheme.subjectsAccent.withOpacity(0.1),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.network(
                          subject['imageUrl'],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    
                    // Details
                    Padding(
                      padding: EdgeInsets.all(SPMSTheme.spacingM),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subject['title'],
                            style: SPMSTheme.headingSmall,
                          ),
                          SizedBox(height: SPMSTheme.spacingM),
                          _buildDetailRow("Professor", subject['professor']),
                          _buildDetailRow("Email", subject['email']),
                          _buildDetailRow("Course Code", subject['courseCode']),
                          _buildDetailRow("Date", subject['date']),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: SPMSTheme.spacingXL),

              // Vertical Stack of Content Cards
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildLecturesCard(context),
                  SizedBox(height: SPMSTheme.spacingM),
                  _buildAssignmentsCard(context),
                  SizedBox(height: SPMSTheme.spacingM),
                  _buildNotesCard(context),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: SPMSTheme.spacingS),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: SPMSTheme.labelMedium.copyWith(
                color: SPMSTheme.subtleText,
              ),
            ),
          ),
          SizedBox(width: SPMSTheme.spacingS),
          Expanded(
            child: Text(
              value == 'None' ? 'Not assigned' : value,
              style: SPMSTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLecturesCard(BuildContext context) {
    return Container(
      decoration: SPMSTheme.accentCardDecoration(SPMSTheme.subjectsAccent),
      child: Padding(
        padding: EdgeInsets.all(SPMSTheme.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Lectures",
                  style: SPMSTheme.headingSmall,
                ),
              ],
            ),
            SizedBox(height: SPMSTheme.spacingS),
            ...lectures.map((lecture) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.play_circle_outline,
                color: SPMSTheme.subjectsAccent,
              ),
              title: Text(
                lecture,
                style: SPMSTheme.bodyMedium,
              ),
              trailing: Text(
                "View",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subjectsAccent,
                ),
              ),
              onTap: () {
                // TODO: Open Lecture
              },
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildAssignmentsCard(BuildContext context) {
    return Container(
      decoration: SPMSTheme.accentCardDecoration(SPMSTheme.subjectsAccent),
      child: Padding(
        padding: EdgeInsets.all(SPMSTheme.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Assignments",
                  style: SPMSTheme.headingSmall,
                ),
                TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AddAssignmentDialog(
                        onSubmit: (assignmentName) {
                          // Handle assignment creation
                        },
                      ),
                    );
                  },
                  child: Text(
                    "Add",
                    style: SPMSTheme.bodyMedium.copyWith(
                      color: SPMSTheme.subjectsAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: SPMSTheme.spacingS),
            ...assignments.map((assignment) => Padding(
              padding: EdgeInsets.symmetric(vertical: SPMSTheme.spacingS),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      assignment['name'] ?? '',
                      style: SPMSTheme.bodyMedium,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: SPMSTheme.spacingS,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: assignment['due'] == "No Due"
                          ? SPMSTheme.error.withOpacity(0.1)
                          : SPMSTheme.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      assignment['due'] ?? '',
                      style: SPMSTheme.bodySmall.copyWith(
                        color: assignment['due'] == "No Due"
                            ? SPMSTheme.error
                            : SPMSTheme.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesCard(BuildContext context) {
    return Container(
      decoration: SPMSTheme.accentCardDecoration(SPMSTheme.subjectsAccent),
      child: Padding(
        padding: EdgeInsets.all(SPMSTheme.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Notes",
                  style: SPMSTheme.headingSmall,
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddNoteScreen(
                          onSave: (title, content) {
                            // Handle note saving
                            print('New note created: $title - $content');
                          },
                        ),
                      ),
                    );
                  },
                  child: Text(
                    "New",
                    style: SPMSTheme.bodyMedium.copyWith(
                      color: SPMSTheme.subjectsAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: SPMSTheme.spacingS),
            ...notes.map((note) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size(24, 24),
                ),
                child: Text(
                  "Open",
                  style: SPMSTheme.bodyMedium.copyWith(
                    color: SPMSTheme.subjectsAccent,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddNoteScreen(
                        onSave: (title, content) {
                          // Handle note update
                          print('Note updated: $title - $content');
                        },
                        initialTitle: note, // Pass existing note title
                        initialContent: "", // Pass existing note content if available
                      ),
                    ),
                  );
                },
              ),
              title: Padding(
                padding: EdgeInsets.only(left: SPMSTheme.spacingS),
                child: Text(
                  note,
                  style: SPMSTheme.bodyMedium,
                ),
              ),
              trailing: Icon(
                Icons.note_outlined,
                color: SPMSTheme.subjectsAccent,
              ),
            )),
          ],
        ),
      ),
    );
  }
}