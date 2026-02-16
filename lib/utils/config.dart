// ignore_for_file: strict_top_level_inference

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

enum Environments { local, test, prod }

class Config {
  Environments? environment;
  static Config? instance;

  factory Config() => instance ??= Config._();

  Config._();

  String get baseUrl {
    switch (environment ?? Environments.prod) {
      case Environments.local:
        return 'http://192.168.29.121:8000/api';
      case Environments.test:
        return 'http://192.168.29.121:8000/api';
      case Environments.prod:
        return 'http://192.168.29.121:8000/api';
    }
  }

  void setEnvironment(Environments newEnvironment) {
    environment = newEnvironment;
  }

  bool get showLogs => kDebugMode;
}

void hideKeyboard(context) => FocusScope.of(context).requestFocus(FocusNode());
