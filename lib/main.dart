import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/notes_model.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:path_provider/path_provider.dart';
import 'homepage.dart';
import 'package:hive/hive.dart';

void main()  async { 

  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  var directory = await getApplicationDocumentsDirectory();
  Hive.init(directory.path);

  Hive.registerAdapter(NotesModelAdapter());
  await Hive.openBox<NotesModel>('notes');// create a file with notesModel // and notes is file name

  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch : Colors.blue,
      ),
      home: HomeScreen()
    );
  }
}






