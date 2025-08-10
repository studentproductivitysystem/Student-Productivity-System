import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';

class AssignmentsCard extends StatelessWidget {
  final Color accentColor;

  const AssignmentsCard({Key? key, required this.accentColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SPMSTheme.accentCardDecoration(accentColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with accent color
          Container(
            padding: EdgeInsets.all(SPMSTheme.spacingM),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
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
                    color: accentColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.assignment_outlined,
                    color: accentColor,
                    size: 24,
                  ),
                ),
                SizedBox(width: SPMSTheme.spacingM),
                Text(
                  "Assignments",
                  style: SPMSTheme.headingMedium,
                ),
              ],
            ),
          ),
          
          // Assignments list
          Padding(
            padding: EdgeInsets.all(SPMSTheme.spacingM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAssignmentRow("Assignment 3", "SDA", "10 Nov", isDue: true),
                Divider(height: 24),
                _buildAssignmentRow("Assignment 2", "DBS", "1 Dec", isDue: false),
                Divider(height: 24),
                _buildAssignmentRow("Assignment 4", "BPE", "No Due", isDue: false),
                
                // View all button
                SizedBox(height: SPMSTheme.spacingM),
                Center(
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "View All Assignments",
                      style: SPMSTheme.bodyMedium.copyWith(
                        color: accentColor,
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

  Widget _buildAssignmentRow(String name, String subject, String due, {bool isDue = false}) {
    // Choose status colors based on due status
    final Color statusColor = isDue ? SPMSTheme.error : SPMSTheme.success;
    final Color statusBgColor = isDue ? SPMSTheme.error.withOpacity(0.1) : SPMSTheme.success.withOpacity(0.1);
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Assignment details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: SPMSTheme.bodyLarge,
              ),
              SizedBox(height: 4),
              Text(
                subject,
                style: SPMSTheme.bodySmall,
              ),
            ],
          ),
        ),
        
        // Due date with appropriate styling
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: SPMSTheme.spacingS,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: statusBgColor,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            due,
            style: SPMSTheme.bodySmall.copyWith(
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}