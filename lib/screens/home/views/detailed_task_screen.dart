import 'package:flutter/material.dart';
import 'package:tasky/core/utils/app_assets.dart';
import 'package:tasky/screens/home/data/firebase/fbs_task.dart';
import 'package:tasky/screens/home/data/model/task_model.dart';
import 'package:tasky/screens/home/views/home_screen.dart';
import 'package:tasky/screens/home/widgets/alert_dialog.dart';
import 'package:tasky/screens/home/widgets/is_completed_radio_widget.dart';

class DetailedTaskScreen extends StatefulWidget {
  const DetailedTaskScreen({required this.taskItem, super.key});
  final TaskModel taskItem;
  static const routeName = 'DetailedTaskScreen';

  @override
  State<DetailedTaskScreen> createState() => _DetailedTaskScreenState();
}

class _DetailedTaskScreenState extends State<DetailedTaskScreen> {
  DateTime selectedDate = DateTime.now();
  late int priorityIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: Color(0xffD1CFDB),
                ),
                child: Icon(Icons.close, color: Color(0xffFC0C0C), size: 24),
              ),
            ),
            SizedBox(height: 40),

            Row(
              spacing: 8,
              children: [
                GestureDetector(
                  onTap: isCompletedTap,
                  child: IsCompletedRadioWidget(taskItem: widget.taskItem),
                ),
                Text(
                  widget.taskItem.title.toString(),
                  style: TextStyle(
                    color: Color(0xff24252C),
                    fontWeight: FontWeight.w400,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            SizedBox(height: 18),
            Text(
              widget.taskItem.description.toString(),
              style: TextStyle(
                color: Color(0xff6E6A7C),
                fontWeight: FontWeight.w400,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 22),
            GestureDetector(
              onTap: () async {
                selectedDate =
                    await showDatePicker(
                      context: context,
                      firstDate: selectedDate,
                      lastDate: DateTime.now().add(Duration(days: 30)),
                      initialDate: DateTime.now(),
                    ) ??
                    DateTime.now();
                setState(() {});
                widget.taskItem.date = selectedDate;
              },
              child: RowDetailsWidget(
                icon: AppAssets.timerImage,
                leftText: 'Task Time',
                rightText:
                    '${widget.taskItem.date!.day}/${widget.taskItem.date!.month}/${widget.taskItem.date!.year}',
              ),
            ),
            SizedBox(height: 28),
            GestureDetector(
              onTap: () async {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialogCustomWidget(
                    onTap: (index) async {
                      priorityIndex = index;
                      setState(() {});
                    },
                  ),
                );
              },
              child: RowDetailsWidget(
                icon: AppAssets.flagImage,
                leftText: 'Task Priority',
                rightText: //widget.taskItem.priority == 1
                    //     ? 'Default' :
                    priorityIndex.toString(),
              ),
            ),
            SizedBox(height: 28),

            GestureDetector(
              onTap: () async {
                FBSTasks.deleteTask(widget.taskItem.id!);
                await Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => HomeScreen()));
              },
              child: Row(
                spacing: 5,
                children: [
                  Icon(Icons.delete_outline, color: Color(0xffFF4949)),
                  Text(
                    'Delete Task',
                    style: TextStyle(
                      color: Color(0xffFF4949),
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            MaterialButton(
              onPressed: () async {
                await FBSTasks.updateTask(
                  widget.taskItem.id!,
                  widget.taskItem.date!,
                  widget.taskItem.priority!,
                );
                await Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => HomeScreen()));
              },
              minWidth: double.infinity,
              height: 48,
              color: Color(0xff5F33E1),
              textColor: Color(0xffffffff),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text('Edit Task'),
            ),
          ],
        ),
      ),
    );
  }

  void isCompletedTap() async {
    widget.taskItem.isCompleted = !(widget.taskItem.isCompleted!);

    setState(() {});
    FBSTasks.updateTaskIsCompleted(
      widget.taskItem.id!,
      widget.taskItem.isCompleted!,
    );
  }
}

class RowDetailsWidget extends StatelessWidget {
  const RowDetailsWidget({
    required this.icon,
    required this.leftText,
    required this.rightText,
    super.key,
  });
  final String icon;
  final String leftText;
  final String rightText;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      children: [
        Image.asset(icon),
        Text(
          leftText,
          style: TextStyle(
            color: Color(0xff24252C),
            fontWeight: FontWeight.w400,
            fontSize: 16,
          ),
        ),
        const Spacer(),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Color(0xffD1CFDB),
          ),
          child: Text(
            rightText,
            style: TextStyle(
              color: Color(0xff24252C),
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
