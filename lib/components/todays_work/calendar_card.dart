import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:spms_app/theme.dart';

class CalendarCard extends StatelessWidget {
  final CalendarFormat calendarFormat;
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final Function(DateTime, DateTime) onDaySelected;
  final Function(CalendarFormat) onFormatChanged;
  final Function(DateTime) onPageChanged;

  const CalendarCard({
    Key? key,
    required this.calendarFormat,
    required this.focusedDay,
    required this.selectedDay,
    required this.onDaySelected,
    required this.onFormatChanged,
    required this.onPageChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SPMSTheme.accentCardDecoration(SPMSTheme.todaysWorkAccent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with accent color (like ProjectsCard)
          Container(
            padding: EdgeInsets.all(SPMSTheme.spacingM),
            decoration: BoxDecoration(
              color: SPMSTheme.todaysWorkAccent.withOpacity(0.1),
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
                    color: SPMSTheme.todaysWorkAccent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.calendar_today,
                    color: SPMSTheme.todaysWorkAccent,
                    size: 24,
                  ),
                ),
                SizedBox(width: SPMSTheme.spacingM),
                Text(
                  "Calendar",
                  style: SPMSTheme.headingMedium,
                ),
              ],
            ),
          ),

          // Calendar content
          Container(
            height: 400,
            padding: EdgeInsets.all(SPMSTheme.spacingM),
            child: TableCalendar(
              firstDay: DateTime.utc(2023, 1, 1),
              lastDay: DateTime.utc(2025, 12, 31),
              focusedDay: focusedDay,
              calendarFormat: calendarFormat,
              selectedDayPredicate: (day) => isSameDay(selectedDay, day),
              onDaySelected: onDaySelected,
              onFormatChanged: (format) => onFormatChanged(format),
              onPageChanged: onPageChanged,
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: SPMSTheme.todaysWorkAccent.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: SPMSTheme.todaysWorkAccent,
                  shape: BoxShape.circle,
                ),
                todayTextStyle: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.onSurfaceColor,
                ),
                selectedTextStyle: SPMSTheme.bodyMedium.copyWith(
                  color: Colors.white,
                ),
                defaultTextStyle: SPMSTheme.bodyMedium,
                weekendTextStyle: SPMSTheme.bodyMedium,
              ),
              headerStyle: HeaderStyle(
                formatButtonVisible: true,
                titleCentered: true,
                formatButtonDecoration: BoxDecoration(
                  color: SPMSTheme.todaysWorkAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                formatButtonTextStyle: SPMSTheme.bodySmall.copyWith(
                  color: SPMSTheme.todaysWorkAccent,
                ),
                titleTextStyle: SPMSTheme.headingSmall,
                leftChevronIcon: Icon(
                  Icons.chevron_left,
                  color: SPMSTheme.todaysWorkAccent,
                ),
                rightChevronIcon: Icon(
                  Icons.chevron_right,
                  color: SPMSTheme.todaysWorkAccent,
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: SPMSTheme.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                weekendStyle: SPMSTheme.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}