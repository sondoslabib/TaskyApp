import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tasky/screens/auth/data/model/user_model.dart';
import 'package:tasky/core/network/result_firebase.dart';

abstract class FBAUser {
  static CollectionReference<UserModel> get _getCollection {
    return FirebaseFirestore.instance
        .collection(UserModel.collection)
        .withConverter<UserModel>(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (userData, _) => userData.toJson(),
        );
  }

  static Future<void> addUser(UserModel user) async {
    try {
      await _getCollection.doc(user.id).set(user);
    } catch (e) {
      throw '$e';
    }
  }

  static Future<ResultFB<UserModel>> registerUser(UserModel user) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: user.email ?? "",
            password: user.password ?? "",
          );
      final token = credential.user?.uid;
      user.id = token ?? "";
      await FBAUser.addUser(user);
      return SucessFB(data: user);
    } catch (e) {
      return ErrorFB(e.toString());
    }
  }

  static Future<ResultFB<UserCredential>> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return SucessFB(data: credential);
    } catch (e) {
      return ErrorFB(e.toString());
    }
  }
}
