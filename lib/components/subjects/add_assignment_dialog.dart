import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';

class AddAssignmentDialog extends StatelessWidget {
  final Function(String) onSubmit;

  const AddAssignmentDialog({Key? key, required this.onSubmit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.all(SPMSTheme.spacingXL),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(SPMSTheme.spacingXL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Add Assignment",
              style: SPMSTheme.headingMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: SPMSTheme.spacingXL),
            TextField(
              decoration: SPMSTheme.inputDecoration.copyWith(
                labelText: "Assignment Name*",
                prefixIcon: Icon(Icons.assignment, color: SPMSTheme.subjectsAccent),
              ),
            ),
            SizedBox(height: SPMSTheme.spacingL),
            TextField(
              decoration: SPMSTheme.inputDecoration.copyWith(
                labelText: "Due Date",
                prefixIcon: Icon(Icons.calendar_today, color: SPMSTheme.subjectsAccent),
              ),
              keyboardType: TextInputType.datetime,
            ),
            SizedBox(height: SPMSTheme.spacingXL),
            ElevatedButton(
              onPressed: () {
                // TODO: Get values and call onSubmit
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: SPMSTheme.subjectsAccent,
              ),
              child: Text("Add Assignment", style: SPMSTheme.labelLarge),
            ),
          ],
        ),
      ),
    );
  }
}