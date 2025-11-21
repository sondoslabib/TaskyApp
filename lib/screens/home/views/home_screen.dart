import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tasky/core/network/result_firebase.dart';
import 'package:tasky/core/utils/app_assets.dart';
import 'package:tasky/core/utils/app_dialog.dart';
import 'package:tasky/core/utils/text_form_field_widget.dart';
import 'package:tasky/core/utils/validator.dart';
import 'package:tasky/screens/auth/views/login_screen.dart';
import 'package:tasky/screens/home/data/firebase/fbs_task.dart';
import 'package:tasky/screens/home/data/model/task_model.dart';
import 'package:tasky/screens/home/widgets/show_bottomsheet_task.dart';
import 'package:tasky/screens/home/widgets/task_item_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController searchField = TextEditingController();

  List<TaskModel> tasksList = [];
  List<TaskModel> completedTasksList = [];
  bool isloading = false;
  DateTime _selectedValue = DateTime.now();
  @override
  void initState() {
    getTasks(_selectedValue);
    getCompletedTasks(_selectedValue);
    super.initState();
  }

  void getTasks(DateTime date) async {
    isloading = true;
    final result = await FBSTasks.getTasks(date);
    switch (result) {
      case SucessFB<List<TaskModel>>():
        tasksList = result.data ?? [];

      case ErrorFB<List<TaskModel>>():
        AppState.errorDialog(context, error: result.toString());
    }
    isloading = false;
    setState(() {});
  }

  void getCompletedTasks(DateTime date) async {
    isloading = true;
    final result = await FBSTasks.getCompletedTasks(date);
    switch (result) {
      case SucessFB<List<TaskModel>>():
        completedTasksList = result.data ?? [];

      case ErrorFB<List<TaskModel>>():
        AppState.errorDialog(context, error: result.toString());
    }
    isloading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(AppAssets.taskyImage),
        actions: [
          InkWell(
            onTap: () {
              FirebaseAuth.instance.signOut();
              Navigator.pushReplacementNamed(context, LoginScreen.routeName);
            },
            child: Row(
              children: [
                Image.asset(AppAssets.logoutImage),
                Text(
                  ' Logout',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xffFF4949),
                  ),
                ),
                SizedBox(width: 10),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextFormFieldWidget(
              controller: searchField,
              validator: Validator.validateName,
              hintText: 'Search for your task...',
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DatePicker(
              DateTime.now().subtract(Duration(days: 3)),
              height: 100,
              daysCount: 30,
              initialSelectedDate: DateTime.now(),
              selectionColor: Color(0xff5F33E1),
              selectedTextColor: Color(0xffffffff),
              onDateChange: (date) async {
                setState(() {
                  _selectedValue = date;
                  getTasks(date);
                  getCompletedTasks(date);
                });
              },
            ),
          ),
          Expanded(child: isloading ? _LoadingStateUI() : _ListOfTasksState()),
          SizedBox(height: 10),
          Expanded(child: comletedTasksState()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => ShowModalButtonSheetTask(),
          ).whenComplete(() async {
            getTasks(_selectedValue);
          });
        },
        backgroundColor: Color(0xff24252C),
        shape: CircleBorder(),
        child: Icon(Icons.add, color: Color(0xff5F33E1)),
      ),
    );
  }

  Widget _LoadingStateUI() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [CircularProgressIndicator()],
      ),
    );
  }

  Widget _ListOfTasksState() {
    return tasksList.isEmpty
        ? NotasksState()
        : Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemBuilder: (context, index) =>
                  TaskItemWidget(taskItem: tasksList[index]),
              separatorBuilder: (context, index) => SizedBox(height: 10),
              itemCount: tasksList.length,
            ),
          );
  }

  Widget NotasksState() {
    return completedTasksList.isNotEmpty
        ? SizedBox()
        : Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 10,
            children: [
              Image.asset(
                AppAssets.notasksImage,
                height: 200,
                width: 330,
                fit: BoxFit.contain,
              ),
              Text(
                'What do you want to do today?',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 20,
                  color: Color(0xff24252C),
                ),
              ),
              Text(
                'Tap + to add your tasks',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xff404147),
                ),
              ),
            ],
          );
  }

  Widget comletedTasksState() {
    return completedTasksList.isEmpty
        ? SizedBox()
        : Column(
            children: [
              Divider(),
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xff6E6A7C)),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Completed',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: Color(0xff24252C),
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  itemBuilder: (context, index) =>
                      TaskItemWidget(taskItem: completedTasksList[index]),
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  itemCount: completedTasksList.length,
                ),
              ),
            ],
          );
  }
}
