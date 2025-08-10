import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';
import 'subject_detail_screen.dart';
import 'package:spms_app/components/subjects/add_subject.dart';

class SubjectsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> subjects = [
    {
      'title': 'SDA - Software Design & Architecture',
      'imageUrl': 'https://cdn-icons-png.flaticon.com/512/1104/1104694.png',
      'professor': 'None',
      'email': 'None',
      'courseCode': 'None',
      'date': 'Feb 3, 2025',
    },
    {
      'title': 'Technical Writing',
      'imageUrl': 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
      'professor': 'Dr. Smith',
      'email': 'smith@example.com',
      'courseCode': 'TW101',
      'date': 'Jan 15, 2025',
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
                "Subjects",
                style: SPMSTheme.headingLarge,
              ),
              Text(
                "Explore your academic courses and materials",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subtleText,
                ),
              ),
              SizedBox(height: SPMSTheme.spacingXL),

              // Subjects Grid Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Course Gallery",
                    style: SPMSTheme.headingMedium,
                  ),
                  
                ],
              ),
              SizedBox(height: SPMSTheme.spacingM),

              // Subjects Grid
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: SPMSTheme.spacingM,
                  crossAxisSpacing: SPMSTheme.spacingM,
                  childAspectRatio: 0.8,
                ),
                itemCount: subjects.length + 1,
                itemBuilder: (context, index) {
                  if (index < subjects.length) {
                    final subject = subjects[index];
                    return _buildSubjectCard(context, subject);
                  } else {
                    return _buildAddNewSubjectCard(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubjectCard(BuildContext context, Map<String, dynamic> subject) {
    final hasProfessor = subject['professor'] != 'None';
    
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SubjectDetailScreen(subject: subject),
          ),
        );
      },
      child: Container(
        decoration: SPMSTheme.accentCardDecoration(SPMSTheme.subjectsAccent),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Course Image
            Expanded(
              flex: 5,
              child: Container(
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
                    fit: BoxFit.contain,
                    width: double.infinity,
                  ),
                ),
              ),
            ),

            // Course Details
            Expanded(
              flex: 4,
              child: Padding(
                padding: EdgeInsets.all(SPMSTheme.spacingM),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Course Title
                      Text(
                        subject['title'].split(' - ')[0],
                        style: SPMSTheme.headingSmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: SPMSTheme.spacingS),

                      // Professor Info
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (hasProfessor)
                            Text(
                              subject['professor'],
                              style: SPMSTheme.labelMedium,
                            ),
                          if (hasProfessor)
                            Text(
                              subject['courseCode'],
                              style: SPMSTheme.bodySmall,
                            ),
                          if (!hasProfessor)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: SPMSTheme.spacingS,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: SPMSTheme.warning.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'No Professor Assigned',
                                style: SPMSTheme.bodySmall.copyWith(
                                  color: SPMSTheme.warning,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddNewSubjectCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AddSubjectDialog(
            onSubmit: (newSubject) {
              // Handle the new subject data
              print(newSubject);
            },
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: SPMSTheme.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: SPMSTheme.subjectsAccent.withOpacity(0.3),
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
                  color: SPMSTheme.subjectsAccent.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.add,
                  size: 36,
                  color: SPMSTheme.subjectsAccent,
                ),
              ),
              SizedBox(height: SPMSTheme.spacingS),
              Text(
                "Add New Subject",
                style: SPMSTheme.bodyMedium.copyWith(
                  color: SPMSTheme.subjectsAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  
}