import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'login_screen.dart';
import 'subjects_screen.dart';
import 'group_members_screen.dart';
import 'todays_work_screen.dart';
import 'projects_screen.dart';
import 'settings_screen.dart';
import 'package:spms_app/components/projects/projects_card.dart';
import 'package:spms_app/components/subjects/assignment_card.dart';
import 'package:spms_app/components/todays_work/calendar_card.dart';
import 'package:spms_app/components/navbar/elevating_nav_bar.dart';
import 'package:spms_app/theme.dart'; // Import the new theme

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController(initialPage: 0);
  
  CalendarFormat _calendarFormat = CalendarFormat.week;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  late final List<Widget> _screens;
  
  // Section accent colors based on theme
  final List<Color> _accentColors = [
    SPMSTheme.homeAccent,
    SPMSTheme.subjectsAccent,
    SPMSTheme.membersAccent,
    SPMSTheme.todaysWorkAccent,
    SPMSTheme.projectsAccent,
    SPMSTheme.settingsAccent,
  ];

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    
    // Initialize screen instances
    _screens = [
      _buildHomeContent(),
      SubjectsScreen(),
      GroupMembersScreen(),
      TodaysWorkScreen(),
      ProjectsScreen(),
      SettingsScreen(),
    ];
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Build the home/dashboard content
  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(SPMSTheme.spacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Welcome back!",
            style: SPMSTheme.headingLarge,
          ),
          Text(
            "Here's an overview of your academic progress",
            style: SPMSTheme.bodyMedium.copyWith(
              color: SPMSTheme.subtleText,
            ),
          ),
          SizedBox(height: SPMSTheme.spacingXL),
          
          // Quick stats row
          Row(
            children: [
              _buildStatCard(
                "3", 
                "Active Projects", 
                Icons.folder_outlined, 
                SPMSTheme.projectsAccent
              ),
              SizedBox(width: SPMSTheme.spacingM),
              _buildStatCard(
                "2", 
                "Due Assignments", 
                Icons.assignment_outlined, 
                SPMSTheme.subjectsAccent
              ),
            ],
          ),
          SizedBox(height: SPMSTheme.spacingL),
          
          // Projects and Assignments
          Column(
            children: [
              ProjectsCard(accentColor: SPMSTheme.projectsAccent),
              SizedBox(height: SPMSTheme.spacingM),
              AssignmentsCard(accentColor: SPMSTheme.subjectsAccent),
            ],
          ),
          SizedBox(height: SPMSTheme.spacingXL),

          SizedBox(height: SPMSTheme.spacingM),
          CalendarCard(
            calendarFormat: _calendarFormat,
            focusedDay: _focusedDay,
            selectedDay: _selectedDay,
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
          ),
        ],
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

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: SPMSTheme.getThemeData(),
      child: Scaffold(
        backgroundColor: SPMSTheme.primaryBackground,
        extendBodyBehindAppBar: true,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: ClipRRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: AppBar(
                elevation: 0,
                automaticallyImplyLeading: false,
                backgroundColor: SPMSTheme.surfaceColor.withOpacity(0.8),
                title: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: _accentColors[_currentIndex].withOpacity(0.2),
                      child: Icon(
                        Icons.person, 
                        color: _accentColors[_currentIndex],
                      ),
                    ),
                    SizedBox(width: SPMSTheme.spacingM),
                    Text(
                      "Student",
                      style: SPMSTheme.headingSmall.copyWith(
                        color: _accentColors[_currentIndex],
                      ),
                    ),
                  ],
                ),
                actions: [
                  IconButton(
                    icon: Icon(
                      Icons.logout, 
                      color: _accentColors[_currentIndex],
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                  )
                ],
              ),
            ),
          ),
        ),
        body: SafeArea(
          child: PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            children: _screens,
          ),
        ),
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            canvasColor: Colors.transparent,
          ),
          child: ElevatingNavBar(
            items: [
              NavItem(
                icon: Icons.home_outlined, 
                label: "Home", 
                accentColor: SPMSTheme.homeAccent
              ),
              NavItem(
                icon: Icons.book_outlined, 
                label: "Subjects", 
                accentColor: SPMSTheme.subjectsAccent
              ),
              NavItem(
                icon: Icons.group_outlined, 
                label: "Members", 
                accentColor: SPMSTheme.membersAccent
              ),
              NavItem(
                icon: Icons.work_outline, 
                label: "Today's Work", 
                accentColor: SPMSTheme.todaysWorkAccent
              ),
              NavItem(
                icon: Icons.folder_outlined, 
                label: "Projects", 
                accentColor: SPMSTheme.projectsAccent
              ),
              NavItem(
                icon: Icons.settings_outlined, 
                label: "Settings", 
                accentColor: SPMSTheme.settingsAccent
              ),
            ],
            currentIndex: _currentIndex,
            onTap: (index) {
              _pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
          ),
        ),
      ),
    );
  }
}