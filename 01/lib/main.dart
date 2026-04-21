import 'dart:io';
import 'package:flutter/material.dart';
import 'package:nguyen_minh_vuong_storage/apps/myapp.dart';
import 'package:sqflite/sqflite.dart';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  //Android / iOS → KHÔNG làm gì thêm

  runApp(MyApp());
}