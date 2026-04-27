
import 'package:flutter/material.dart';
import 'package:nguyen_minh_vuong_storage/apps/myapp.dart';

import 'data/services/database_service.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseService().db;
  runApp(MyApp());
}