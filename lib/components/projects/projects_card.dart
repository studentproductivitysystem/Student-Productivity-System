import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';

class ProjectsCard extends StatelessWidget {
  final Color accentColor;

  const ProjectsCard({Key? key, required this.accentColor}) : super(key: key);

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
                    Icons.folder_outlined,
                    color: accentColor,
                    size: 24,
                  ),
                ),
                SizedBox(width: SPMSTheme.spacingM),
                Text(
                  "Projects",
                  style: SPMSTheme.headingMedium,
                ),
              ],
            ),
          ),

          // Projects list
          Padding(
            padding: EdgeInsets.all(SPMSTheme.spacingM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProjectRow("SDA", "Danyal Me"),
                Divider(height: 24),
                _buildProjectRow("Operating Systems", "Student Me"),
                Divider(height: 24),
                _buildProjectRow("DBS", "Ali Me"),

                // View all button
                SizedBox(height: SPMSTheme.spacingM),
                Center(
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "View All Projects",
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

  Widget _buildProjectRow(String project, String member) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Project name with icon
        Expanded(
          child: Row(
            children: [
              Icon(
                Icons.circle,
                size: 8,
                color: accentColor,
              ),
              SizedBox(width: 8),
              Text(
                project,
                style: SPMSTheme.bodyLarge,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),

        // Member name with light styling
        Text(
          member,
          style: SPMSTheme.bodyMedium.copyWith(
            color: SPMSTheme.subtleText,
          ),
        ),
      ],
    );
  }
}