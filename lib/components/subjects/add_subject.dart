import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spms_app/theme.dart';

// 1. Create a Riverpod provider for form state
final addSubjectFormProvider = StateNotifierProvider<AddSubjectFormNotifier, Map<String, dynamic>>((ref) {
  return AddSubjectFormNotifier();
});

class AddSubjectFormNotifier extends StateNotifier<Map<String, dynamic>> {
  AddSubjectFormNotifier() : super({'title': '', 'description': ''});

  void updateTitle(String value) => state = {...state, 'title': value};
  void updateDescription(String value) => state = {...state, 'description': value};
}

// 2. Stateless Dialog Widget
class AddSubjectDialog extends ConsumerWidget {
  final Function(Map<String, dynamic>) onSubmit;

  const AddSubjectDialog({Key? key, required this.onSubmit}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(addSubjectFormProvider);
    final formNotifier = ref.read(addSubjectFormProvider.notifier);
    final _formKey = GlobalKey<FormState>();

    return Dialog(
      insetPadding: EdgeInsets.all(SPMSTheme.spacingXL),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(SPMSTheme.spacingXL),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Add New Subject",
                style: SPMSTheme.headingMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: SPMSTheme.spacingXL),

              // Title Field
              TextFormField(
                initialValue: formState['title'],
                decoration: SPMSTheme.inputDecoration.copyWith(
                  labelText: "Subject Title*",
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
                onChanged: formNotifier.updateTitle,
              ),
              SizedBox(height: SPMSTheme.spacingL),

              // Description Field
              TextFormField(
                initialValue: formState['description'],
                maxLines: 3,
                decoration: SPMSTheme.inputDecoration.copyWith(
                  labelText: "Description",
                  prefixIcon: Icon(Icons.description),
                ),
                onChanged: formNotifier.updateDescription,
              ),
              SizedBox(height: SPMSTheme.spacingXL),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Cancel"),
                    ),
                  ),
                  SizedBox(width: SPMSTheme.spacingM),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          onSubmit(formState);
                          Navigator.pop(context);
                        }
                      },
                      child: Text("Create"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: SPMSTheme.subjectsAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}