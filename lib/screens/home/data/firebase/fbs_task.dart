import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tasky/core/network/result_firebase.dart';
import 'package:tasky/screens/auth/data/model/user_model.dart';
import 'package:tasky/screens/home/data/model/task_model.dart';

abstract class FBSTasks {
  static CollectionReference<TaskModel> get _getCollection {
    String userToken = FirebaseAuth.instance.currentUser!.uid;
    return FirebaseFirestore.instance
        .collection(UserModel.collection)
        .doc(userToken)
        .collection(TaskModel.taskCollection)
        .withConverter<TaskModel>(
          fromFirestore: (json, _) => TaskModel.fromJson(json.data()!),
          toFirestore: (task, _) => task.toJson(),
        );
  }

  static Future<ResultFB<void>> addTask(TaskModel task) async {
    try {
      final doc = _getCollection.doc();
      task.id = doc.id;
      await doc.set(task);
      return SucessFB();
    } catch (e) {
      return ErrorFB(e.toString());
    }
  }

  static Future<ResultFB<List<TaskModel>>> getTasks(DateTime date) async {
    final DateTime justDate = DateTime(date.year, date.month, date.day);

    try {
      var querySnapshot = await _getCollection
          .where('date', isEqualTo: justDate.millisecondsSinceEpoch)
          .where('isCompleted', isEqualTo: false)
          .orderBy('priority', descending: false)
          .get();

      final taskslList = querySnapshot.docs
          .map<TaskModel>((doc) => doc.data())
          .toList();
      return SucessFB(data: taskslList);
    } catch (e) {
      return ErrorFB(e.toString());
    }
  }

  static Future<ResultFB<List<TaskModel>>> getCompletedTasks(
    DateTime date,
  ) async {
    final DateTime justDate = DateTime(date.year, date.month, date.day);

    try {
      var querySnapshot = await _getCollection
          .where('date', isEqualTo: justDate.millisecondsSinceEpoch)
          .where('isCompleted', isEqualTo: true)
          .orderBy('priority', descending: false)
          .get();

      final taskslList = querySnapshot.docs
          .map<TaskModel>((doc) => doc.data())
          .toList();
      return SucessFB(data: taskslList);
    } catch (e) {
      return ErrorFB(e.toString());
    }
  }

  static Future<void> deleteTask(String id) async {
    var querySnapshot = await _getCollection.where('id', isEqualTo: id).get();
    var docRef = querySnapshot.docs.first.reference;
    return docRef
        .delete()
        .then((value) => print("task deleted"))
        .catchError((error) => print("Failed to delete task: $error"));
  }

  static Future<void> updateTask(
    String id,
    DateTime newDateValue,
    int newPriorityValue,
  ) async {
    var querySnapshot = await _getCollection.where('id', isEqualTo: id).get();
    var docRef = querySnapshot.docs.first.reference;
    return docRef
        .update({'priority': newPriorityValue, 'date': newDateValue})
        .then((value) => print("Pririty Updated"))
        .catchError((error) => print("Failed to update Pririty: $error"));
  }

  static Future<void> updateTaskTime(String id, DateTime newValue) async {
    var querySnapshot = await _getCollection.where('id', isEqualTo: id).get();
    var docRef = querySnapshot.docs.first.reference;
    return docRef
        .update({'date': newValue})
        .then((value) => print("date Updated"))
        .catchError((error) => print("Failed to update date: $error"));
  }

  static Future<void> updateTaskIsCompleted(String id, bool newValue) async {
    var querySnapshot = await _getCollection.where('id', isEqualTo: id).get();
    var docRef = querySnapshot.docs.first.reference;
    return docRef
        .update({'isCompleted': newValue})
        .then((value) => print("task is comleted"))
        .catchError((error) => print("Failed to update iscompleted: $error"));
  }
}
