import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  static final AppState _singleton = AppState._internal();

  AppState._internal();

  factory AppState() => _singleton;

  ThemeMode? themeChoisi;

  bool estConnect = false;

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }
}