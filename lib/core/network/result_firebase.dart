import 'package:flutter/widgets.dart';
import 'package:tasky/screens/auth/data/model/user_model.dart';

sealed class ResultFB<T> {}

class SucessFB<T> extends ResultFB<T> {
  SucessFB({required this.data});
  T data;
}

class ErrorFB<T> extends ResultFB<T> {
  ErrorFB(this.errorMessage);
  String errorMessage;
}
