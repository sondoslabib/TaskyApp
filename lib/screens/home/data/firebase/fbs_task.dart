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
}
