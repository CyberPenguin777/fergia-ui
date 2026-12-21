import 'package:flutter/material.dart';

class SettingsViewModel extends ChangeNotifier {
  String haUrl = "https://tu-servidor:8123";
  String haToken = "TU_TOKEN_DE_ACCESO";
  bool useMock = true;

  void updateConnection({String? url, String? token, bool? mock}) {
    if (url != null) haUrl = url;
    if (token != null) haToken = token;
    if (mock != null) useMock = mock;
    notifyListeners();
  }
}
