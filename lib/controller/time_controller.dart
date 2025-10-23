import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeController with ChangeNotifier {
  Timer? _timer;
  String time = "";

  TimeController() {
    time = DateTime.now().toString();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      time = DateFormat("HH:mm:ss").format(DateTime.now());
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
