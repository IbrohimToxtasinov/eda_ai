import 'package:eda_ai/app/app.dart';
import 'package:flutter/material.dart';

import 'services/get_it/get_it.dart';

void main() async {
  setup();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(App());
}
