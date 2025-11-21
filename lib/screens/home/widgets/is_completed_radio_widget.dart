import 'package:flutter/material.dart';
import 'package:tasky/screens/home/data/model/task_model.dart';
//import 'package:tasky/screens/home/widgets/task_item_widget.dart';

class IsCompletedRadioWidget extends StatelessWidget {
  const IsCompletedRadioWidget({
    required this.taskItem,
    super.key,
    //required this.widget,
  });
  final TaskModel taskItem;
  //final TaskItemWidget widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Color(0xff5F33E1)),
        borderRadius: BorderRadius.circular(20),
        color: Color(0xffffffff),
      ),
      width: 20,
      height: 20,
      child: Container(
        margin: EdgeInsets.all(2),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Color(0xffffffff)),
          borderRadius: BorderRadius.circular(20),
          color: (taskItem.isCompleted!)
              ? Color(0xff5F33E1)
              : Color(0xffffffff),
        ),
      ),
    );
  }
}
