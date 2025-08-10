import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';

class AddNoteScreen extends StatelessWidget {
  final Function(String, String) onSave;
  final String? initialTitle;
  final String? initialContent;

  const AddNoteScreen({
    Key? key,
    required this.onSave,
    this.initialTitle,
    this.initialContent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String title = initialTitle ?? '';
    String content = initialContent ?? '';
    String aiPrompt = '';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: SPMSTheme.surfaceColor,
        elevation: 0,
        foregroundColor: SPMSTheme.onSurfaceColor,
        title: Text("New Note", style: SPMSTheme.headingMedium),
      ),
      backgroundColor: SPMSTheme.primaryBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(SPMSTheme.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                decoration: SPMSTheme.inputDecoration.copyWith(
                  labelText: "Note Title",
                  hintText: "Enter a title",
                ),
                style: SPMSTheme.bodyMedium,
                onChanged: (value) => title = value,
              ),
              SizedBox(height: SPMSTheme.spacingL),
              TextField(
                maxLines: 8,
                decoration: SPMSTheme.inputDecoration.copyWith(
                  labelText: "Note Content",
                  hintText: "Write your notes here...",
                  alignLabelWithHint: true,
                ),
                style: SPMSTheme.bodyMedium,
                onChanged: (value) => content = value,
              ),
              SizedBox(height: SPMSTheme.spacingXL),
              Text(
                "AI Assistance",
                style: SPMSTheme.labelMedium.copyWith(color: SPMSTheme.subtleText),
              ),
              SizedBox(height: SPMSTheme.spacingS),
              TextField(
                decoration: SPMSTheme.inputDecoration.copyWith(
                  hintText: "Enter AI prompt to enhance your notes",
                  suffixIcon: IconButton(
                    icon: Icon(Icons.send, color: SPMSTheme.subjectsAccent),
                    onPressed: () {
                      // TODO: Handle AI prompt submission
                    },
                  ),
                ),
                onChanged: (value) => aiPrompt = value,
              ),
            ],
          ),
        ),
      ),
    );
  }
}