import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';
import 'package:spms_app/screens/group_member_detail_screen.dart';
import 'package:spms_app/components/members/add_member.dart';

class GroupMembersScreen extends StatelessWidget {
  final List<Map<String, String>> groupMembers = [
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
              // Top Section with Title and Description
              Text(
                "Group Members",
                style: SPMSTheme.headingLarge,
              ),
              Text(
                "Manage your project team and track assignments",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
              SizedBox(height: SPMSTheme.spacingXL),
              
              // Quick stats row
              Row(
                children: [
                  _buildStatCard(
                    "2", 
                    "Team Members", 
                    Icons.people_outline, 
                    SPMSTheme.membersAccent
                  ),
                  SizedBox(width: SPMSTheme.spacingM),
                  _buildStatCard(
                    "1", 
                    "Active Projects", 
                    Icons.folder_outlined, 
                    SPMSTheme.projectsAccent
                  ),
                ],
              ),
              SizedBox(height: SPMSTheme.spacingL),

              // Members Table Card
              Container(
                decoration: SPMSTheme.accentCardDecoration(SPMSTheme.membersAccent),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with accent color
                    Container(
                      padding: EdgeInsets.all(SPMSTheme.spacingM),
                      decoration: BoxDecoration(
                        color: SPMSTheme.membersAccent.withOpacity(0.1),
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
                              color: SPMSTheme.membersAccent.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.group_outlined,
                              color: SPMSTheme.membersAccent,
                              size: 24,
                            ),
                          ),
                          SizedBox(width: SPMSTheme.spacingM),
                          Text(
                            "Team Members",
                            style: SPMSTheme.headingMedium,
                          ),
                          Spacer(),
                          _buildAddButton(context),
                        ],
                      ),
                    ),
                    
                    // Table Header
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        SPMSTheme.spacingM, 
                        SPMSTheme.spacingM, 
                        SPMSTheme.spacingM, 
                        SPMSTheme.spacingS
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text(
                              "NAME",
                              style: SPMSTheme.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: SPMSTheme.subtleText,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              "PROJECT",
                              style: SPMSTheme.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: SPMSTheme.subtleText,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 4,
                            child: Text(
                              "TASK",
                              style: SPMSTheme.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: SPMSTheme.subtleText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(
                      height: 1,
                      thickness: 1,
                      indent: SPMSTheme.spacingM,
                      endIndent: SPMSTheme.spacingM,
                      color: SPMSTheme.subtleText.withOpacity(0.1),
                    ),

                    // Member Rows
                    ...groupMembers.map((member) => _buildMemberRow(context, member)),
                    
                    // View all button
                    SizedBox(height: SPMSTheme.spacingM),
                    Center(
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "View All Members",
                          style: SPMSTheme.bodyMedium.copyWith(
                            color: SPMSTheme.membersAccent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: SPMSTheme.spacingS),
                  ],
                ),
              ),
              
              SizedBox(height: SPMSTheme.spacingXL),
              
              // Additional section - Project Distribution
              Text(
                "Project Distribution",
                style: SPMSTheme.headingMedium,
              ),
              SizedBox(height: SPMSTheme.spacingS),
              Text(
                "Team members allocated to each project",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
              SizedBox(height: SPMSTheme.spacingM),
              
              // Project distribution cards
              Container(
                decoration: SPMSTheme.accentCardDecoration(SPMSTheme.projectsAccent),
                padding: EdgeInsets.all(SPMSTheme.spacingM),
                child: Column(
                  children: [
                    _buildProjectDistributionRow("SDA", 1),
                    SizedBox(height: SPMSTheme.spacingM),
                    _buildProjectDistributionRow("BPE", 1),
                    SizedBox(height: SPMSTheme.spacingM),
                    _buildProjectDistributionRow("DBS", 0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  // Quick stat card widget
  Widget _buildStatCard(String number, String label, IconData icon, Color accentColor) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(SPMSTheme.spacingM),
        decoration: BoxDecoration(
          color: accentColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: accentColor.withOpacity(0.2), width: 1),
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
                icon,
                color: accentColor,
                size: 24,
              ),
            ),
            SizedBox(width: SPMSTheme.spacingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    number,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: SPMSTheme.onSurfaceColor,
                    ),
                  ),
                  Text(
                    label,
                    style: SPMSTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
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
  
  Widget _buildMemberRow(BuildContext context, Map<String, String> member) {
    final bool noDue = member['task']?.toLowerCase() == 'no due';
    final Color statusColor = noDue ? SPMSTheme.error : SPMSTheme.success;
    
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => GroupMemberDetailsScreen(member: member),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: SPMSTheme.spacingM,
          horizontal: SPMSTheme.spacingM,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: SPMSTheme.subtleText.withOpacity(0.1),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            // Member Avatar and Name
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: SPMSTheme.membersAccent.withOpacity(0.2),
                    radius: 16,
                    child: Text(
                      member['name']?[0] ?? '',
                      style: TextStyle(
                        color: SPMSTheme.membersAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: SPMSTheme.spacingS),
                  Expanded(
                    child: Text(
                      member['name'] ?? '',
                      style: SPMSTheme.bodyMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            
            // Project Column
            Expanded(
              flex: 3,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: SPMSTheme.spacingS,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: SPMSTheme.projectsAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  member['project'] ?? '',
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
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: SPMSTheme.spacingS),
                  Expanded(
                    child: Text(
                      member['task'] ?? '',
                      style: SPMSTheme.bodyMedium.copyWith(
                        color: noDue ? SPMSTheme.error : SPMSTheme.onSurfaceColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildProjectDistributionRow(String projectName, int memberCount) {
    final double percentage = memberCount > 0 ? (memberCount / 2) * 100 : 0;
    
    return Row(
      children: [
        // Project Name
        SizedBox(
          width: 60,
          child: Text(
            projectName,
            style: SPMSTheme.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(width: SPMSTheme.spacingM),
        
        // Progress Bar
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: percentage / 100,
                  backgroundColor: SPMSTheme.subtleText.withOpacity(0.1),
                  color: SPMSTheme.projectsAccent,
                  minHeight: 8,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "$memberCount members (${percentage.toInt()}%)",
                style: SPMSTheme.bodySmall.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}