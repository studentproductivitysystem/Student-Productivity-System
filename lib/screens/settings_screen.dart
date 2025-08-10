import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final double profileCompletion = 0.85; // 85%

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                "Settings",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 24),

              // Profile Completion Card
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Progress Bar
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 100,
                            height: 100,
                            child: CircularProgressIndicator(
                              value: profileCompletion,
                              strokeWidth: 10,
                              backgroundColor: Colors.grey[300],
                              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF8000FF)),
                            ),
                          ),
                          Text("${(profileCompletion * 100).round()}%"),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Profile Informations",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          // TODO: Complete Profile Action
                        },
                        child: Text("Complete your profile"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF8000FF),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),

              // User Management Section
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "User Management",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 16),
                      _buildUserItem(title: "Profile", subtitle: "Name, Surname, Email address"),
                      Divider(),
                      _buildUserItem(title: "Password", subtitle: "Your email address is dmataraci@gmail.com"),
                      Divider(),
                      _buildUserItem(title: "Notifications", subtitle: "We will send you notifications"),
                      Divider(),
                      _buildUserItem(title: "Time zone", subtitle: "Your timezone is currently set to Pacific Time (US)"),
                      Divider(),
                      _buildDeactivateItem(),
                      SizedBox(height: 16),
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // TODO: Add Account
                          },
                          icon: Icon(Icons.add),
                          label: Text("Add account"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF8000FF),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper to build User Item
  Widget _buildUserItem({required String title, required String subtitle}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // TODO: Navigate to setting details
      },
    );
  }

  // Special Deactivate Account Row
  Widget _buildDeactivateItem() {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text("Deactivate account", style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text("If you no longer want to receive emails..."),
      trailing: ElevatedButton(
        onPressed: () {
          // TODO: Deactivate action
        },
        child: Text("Deactivate"),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
