import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';
import 'package:spms_app/components/todays_work/calendar_card.dart';
import 'package:spms_app/components/subjects/assignment_card.dart';
import 'package:spms_app/components/projects/tasks_card.dart';
import 'package:table_calendar/table_calendar.dart';

class TodaysWorkScreen extends StatelessWidget {
  final List<Map<String, String>> todaysTasks = [
    {
      'name': 'Shadab',
      'project': 'SDA',
      'task': 'First Job',
    },
    {
      'name': 'Husnain',
      'project': 'BPE',
      'task': 'No Due',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SPMSTheme.primaryBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(SPMSTheme.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Text(
                "Today's Work",
                style: SPMSTheme.headingLarge,
              ),
              Text(
                "Daily tasks and schedule overview",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
              SizedBox(height: SPMSTheme.spacingXL),

              // Calendar Section - Using the imported CalendarCard component
              CalendarCard(
                calendarFormat: CalendarFormat.week,
                focusedDay: DateTime.now(),
                selectedDay: DateTime.now(),
                onDaySelected: (selectedDay, focusedDay) {
                  // Handle day selection
                },
                onFormatChanged: (format) {
                  // Handle format change
                },
                onPageChanged: (focusedDay) {
                  // Handle page change
                },
              ),
              SizedBox(height: SPMSTheme.spacingXL),

              // Assignments Card
              AssignmentsCard(accentColor: SPMSTheme.todaysWorkAccent),
              SizedBox(height: SPMSTheme.spacingXL),

              // Team Tasks Section - Now using TasksCard
              TasksCard(
                tasks: todaysTasks, // Pass the tasks data
              ),
            ],
          ),
        ),
      ),
    );
  }
}