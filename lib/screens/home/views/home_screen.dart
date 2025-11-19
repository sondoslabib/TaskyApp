import 'package:flutter/material.dart';
import 'package:tasky/core/utils/app_assets.dart';
import 'package:tasky/screens/home/widgets/show_bottomsheet_task.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = 'HomeScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Image.asset(AppAssets.taskyImage),
        actions: [
          Image.asset(AppAssets.logoutImage),
          Text(
            ' Logout',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xffFF4949),
            ),
          ),
        ],
      ),
      body: Column(
        spacing: 10,
        children: [
          SizedBox(height: 90),
          Image.asset(AppAssets.notasksImage),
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
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => ShowModalButtonSheetTask(),
          );
        },
        backgroundColor: Color(0xff24252C),
        shape: CircleBorder(),
        child: Icon(Icons.add, color: Color(0xff5F33E1)),
      ),
    );
  }
}
