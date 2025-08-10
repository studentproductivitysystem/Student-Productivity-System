import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';
import 'project_detail_screen.dart';
import 'package:spms_app/components/projects/tasks_card.dart';
import 'package:spms_app/components/projects/add_project_dialog.dart';

class ProjectsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> projects = [
    {
      'title': 'SDA',
      'status': 'Ongoing',
      'imageUrl': 'https://cdn-icons-png.flaticon.com/512/809/809957.png',
      'startDate': 'Jan 23, 2025',
      'endDate': 'Feb 3, 2025',
      'progress': 0.7,
      'teamCount': 3,
    },
    {
      'title': 'BPE',
      'status': 'Planning',
      'imageUrl': 'https://cdn-icons-png.flaticon.com/512/809/809957.png',
      'startDate': 'Feb 15, 2025',
      'endDate': 'Mar 10, 2025',
      'progress': 0.2,
      'teamCount': 2,
    },
    {
      'title': 'DBS',
      'status': 'Completed',
      'imageUrl': 'https://cdn-icons-png.flaticon.com/512/809/809957.png',
      'startDate': 'Dec 1, 2024',
      'endDate': 'Dec 25, 2024',
      'progress': 1.0,
      'teamCount': 2,
    },
  ];

  // Add these sample lists (replace with your actual data)
  final List<String> subjects = ['SDA', 'BPE', 'DBS'];
  final List<String> teamMembers = ['Shadab', 'Husnain', 'Danyal'];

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
                "Projects",
                style: SPMSTheme.headingLarge,
              ),
              Text(
                "Manage your academic and collaborative projects",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
              SizedBox(height: SPMSTheme.spacingXL),
              
              // Quick stats row
              Row(
                children: [
                  _buildStatCard(
                    "${projects.length}", 
                    "Total Projects", 
                    Icons.folder_outlined, 
                    SPMSTheme.projectsAccent
                  ),
                  SizedBox(width: SPMSTheme.spacingM),
                  _buildStatCard(
                    "2", 
                    "Ongoing Projects", 
                    Icons.timelapse_outlined, 
                    SPMSTheme.todaysWorkAccent
                  ),
                ],
              ),
              SizedBox(height: SPMSTheme.spacingL),
              
              // Projects Grid Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Project Gallery",
                    style: SPMSTheme.headingMedium,
                  ),
                ],
              ),
              SizedBox(height: SPMSTheme.spacingM),
              
              // Projects Grid
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  mainAxisSpacing: SPMSTheme.spacingM,
                  crossAxisSpacing: SPMSTheme.spacingM,
                  childAspectRatio: 0.75,
                  ),
                  itemCount: projects.length + 1, // projects + "Add New"
                  itemBuilder: (context, index) {
                    if (index < projects.length) {
                      final project = projects[index];
                    return _buildProjectCard(context, project);
                    } else {
                      return _buildAddNewProjectCard(context);
                    }
                  },
                ),
              
              SizedBox(height: SPMSTheme.spacingXL),
              
              // Project Timeline Section
              Text(
                "Project Timeline",
                style: SPMSTheme.headingMedium,
              ),
              SizedBox(height: SPMSTheme.spacingS),
              Text(
                "Track progress and upcoming deadlines",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
              SizedBox(height: SPMSTheme.spacingM),
              
              // Project Timeline Cards
              ...projects.map((project) => _buildProjectTimelineCard(project)),

              // New Team Tasks Section
              SizedBox(height: SPMSTheme.spacingXL),
              Text(
                "Team Tasks",
                style: SPMSTheme.headingMedium,
              ),
              SizedBox(height: SPMSTheme.spacingS),
              Text(
                "Track your team's progress on current projects",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
              SizedBox(height: SPMSTheme.spacingM),
              TasksCard(
                tasks: [
                  {
                    'name': 'Shadab',
                    'project': 'SDA',
                    'task': 'UI Design',
                  },
                  {
                    'name': 'Husnain',
                    'project': 'BPE',
                    'task': 'Backend Development',
                  },
                  {
                    'name': 'Danyal',
                    'project': 'DBS',
                    'task': 'No Due',
                  },
                ],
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
  
  // Build project card
  Widget _buildProjectCard(BuildContext context, Map<String, dynamic> project) {
    Color statusColor;
    Color statusBgColor;
    
    switch (project['status'].toString().toLowerCase()) {
      case 'ongoing':
        statusColor = SPMSTheme.todaysWorkAccent;
        statusBgColor = SPMSTheme.todaysWorkAccent.withOpacity(0.1);
        break;
      case 'completed':
        statusColor = SPMSTheme.success;
        statusBgColor = SPMSTheme.success.withOpacity(0.1);
        break;
      case 'planning':
        statusColor = SPMSTheme.subtleText;
        statusBgColor = SPMSTheme.subtleText.withOpacity(0.1);
        break;
      default:
        statusColor = SPMSTheme.subtleText;
        statusBgColor = SPMSTheme.subtleText.withOpacity(0.1);
    }
    
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProjectDetailScreen(project: project),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: SPMSTheme.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Project Image
            Expanded(
              flex: 5,
              child: Container(
                decoration: BoxDecoration(
                  color: SPMSTheme.projectsAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    project['imageUrl'],
                    fit: BoxFit.contain,
                    width: double.infinity,
                  ),
                ),
              ),
            ),
            
            // Progress Indicator
            Container(
              height: 4,
              child: ClipRRect(
                borderRadius: BorderRadius.zero,
                child: LinearProgressIndicator(
                  value: project['progress'] ?? 0.0,
                  backgroundColor: SPMSTheme.subtleText.withOpacity(0.1),
                  color: SPMSTheme.projectsAccent,
                ),
              ),
            ),
            
            // Project Details
            Expanded(
              flex: 4,
              child: Padding(
                padding: EdgeInsets.all(SPMSTheme.spacingM),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title
                    Text(
                      project['title'] ?? '',
                      style: SPMSTheme.headingSmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    // Status and Team Count
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Status Badge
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
                            project['status'] ?? '',
                            style: SPMSTheme.bodySmall.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        
                        // Team Count
                        Row(
                          children: [
                            Icon(
                              Icons.people_outline,
                              size: 16,
                              color: SPMSTheme.subtleText,
                            ),
                            SizedBox(width: 4),
                            Text(
                              "${project['teamCount'] ?? 0}",
                              style: SPMSTheme.bodySmall.copyWith(
                                color: SPMSTheme.subtleText,
                              ),
                            ),
                          ],
                        ),
                      ],
                  ),
                ],
              ),
            ),
            ),
          ],
        ),
      ),
    );
  }

  // Build add new project card
  Widget _buildAddNewProjectCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddProjectScreen(
              subjects: subjects,
              teamMembers: teamMembers,
              onSubmit: (newProject) {
                // Handle project creation
                print('New project: $newProject');
              },
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: SPMSTheme.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: SPMSTheme.projectsAccent.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(SPMSTheme.spacingM),
                decoration: BoxDecoration(
                  color: SPMSTheme.projectsAccent.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.add,
                  size: 36,
                  color: SPMSTheme.projectsAccent,
                ),
              ),
              SizedBox(height: SPMSTheme.spacingS),
              Text(
                "Add New Project",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.projectsAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  // Project Timeline Card
  Widget _buildProjectTimelineCard(Map<String, dynamic> project) {
    Color statusColor;
    
    switch (project['status'].toString().toLowerCase()) {
      case 'ongoing':
        statusColor = SPMSTheme.todaysWorkAccent;
        break;
      case 'completed':
        statusColor = SPMSTheme.success;
        break;
      case 'planning':
        statusColor = SPMSTheme.subtleText;
        break;
      default:
        statusColor = SPMSTheme.subtleText;
    }
    
    return Container(
      margin: EdgeInsets.only(bottom: SPMSTheme.spacingM),
      decoration: SPMSTheme.accentCardDecoration(SPMSTheme.projectsAccent),
      child: Padding(
        padding: EdgeInsets.all(SPMSTheme.spacingM),
        child: Row(
          children: [
            // Project Icon
            Container(
              padding: EdgeInsets.all(SPMSTheme.spacingM),
              decoration: BoxDecoration(
                color: SPMSTheme.projectsAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.folder_outlined,
                color: SPMSTheme.projectsAccent,
                size: 28,
              ),
            ),
            SizedBox(width: SPMSTheme.spacingM),
            
            // Project Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Status
                  Row(
                    children: [
                      Text(
                        project['title'] ?? '',
                        style: SPMSTheme.headingSmall,
                      ),
                      SizedBox(width: SPMSTheme.spacingS),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  
                  // Dates
                  Text(
                    "${project['startDate']} - ${project['endDate']}",
                    style: SPMSTheme.bodySmall.copyWith(
                      color: SPMSTheme.subtleText,
                    ),
                  ),
                  SizedBox(height: SPMSTheme.spacingS),
                  
                                    // Progress Bar
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: project['progress'] ?? 0.0,
                          backgroundColor: SPMSTheme.subtleText.withOpacity(0.1),
                          color: SPMSTheme.projectsAccent,
                        ),
                      ),
                      SizedBox(width: SPMSTheme.spacingS),
                      Text(
                        "${((project['progress'] ?? 0.0) * 100).round()}%",
                        style: SPMSTheme.bodySmall.copyWith(
                          fontWeight: FontWeight.w600,
                          color: SPMSTheme.onSurfaceColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
