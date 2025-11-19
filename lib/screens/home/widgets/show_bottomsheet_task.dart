import 'package:flutter/material.dart';
import 'package:tasky/core/network/result_firebase.dart';
import 'package:tasky/core/utils/app_assets.dart';
import 'package:tasky/core/utils/app_dialog.dart';
import 'package:tasky/core/utils/text_form_field_widget.dart';
import 'package:tasky/core/utils/validator.dart';
import 'package:tasky/screens/home/data/firebase/fbs_task.dart';
import 'package:tasky/screens/home/data/model/task_model.dart';
import 'package:tasky/screens/home/widgets/alert_dialog.dart';

class ShowModalButtonSheetTask extends StatefulWidget {
  const ShowModalButtonSheetTask({super.key});

  @override
  State<ShowModalButtonSheetTask> createState() =>
      _ShowModalButtonSheetTaskState();
}

class _ShowModalButtonSheetTaskState extends State<ShowModalButtonSheetTask> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 10,
          children: [
            Text(
              'Add Task',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                color: Color(0xff24252C),
              ),
            ),
            TextFormFieldWidget(
              controller: taskName,
              validator: Validator.validateName,
              hintText: 'Do math homework',
            ),
            TextFormFieldWidget(
              controller: taskDescription,
              validator: Validator.validateName,
              hintText: 'Description',
            ),
            Row(
              spacing: 10,
              children: [
                _iconInkWell(
                  onpressed: () async {
                    selectedDate =
                        await showDatePicker(
                          context: context,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(Duration(days: 30)),
                          initialDate: DateTime.now(),
                        ) ??
                        DateTime.now();
                  },
                  imagePath: AppAssets.timerImage,
                ),
                _iconInkWell(
                  onpressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialogCustomWidget(
                        onTap: (index) {
                          priorityIndex = index;
                          print(priorityIndex);
                        },
                      ),
                    );
                  },
                  imagePath: AppAssets.flagImage,
                ),
                const Spacer(),
                _iconInkWell(
                  onpressed: onPressedSendTask,
                  imagePath: AppAssets.sendImage,
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _iconInkWell({
    required void Function() onpressed,
    required imagePath,
  }) {
    return InkWell(onTap: onpressed, child: Image.asset(imagePath));
  }

  late TextEditingController taskName;
  late TextEditingController taskDescription;
  late DateTime selectedDate = DateTime.now();
  late int priorityIndex = 1;

  Future<void> onPressedSendTask() async {
    AppState.loadingDialog(context);
    final result = await FBSTasks.addTask(
      TaskModel(
        title: taskName.text,
        description: taskDescription.text,
        date: selectedDate,
        priority: priorityIndex,
      ),
    );
    switch (result) {
      case SucessFB<void>():
        Navigator.of(context).pop();
        Navigator.of(context).pop();
      case ErrorFB<void>():
        Navigator.of(context).pop();
        AppState.errorDialog(context, error: result.errorMessage);
    }
  }

  @override
  void initState() {
    super.initState();
    taskName = TextEditingController();
    taskDescription = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    taskName.dispose();
    taskDescription.dispose();
  }
}
