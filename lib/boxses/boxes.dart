
import 'package:flutter_application_1/models/notes_model.dart';
import 'package:hive_flutter/hive_flutter.dart';


class Boxes {

static Box<NotesModel> getData() =>Hive.box<NotesModel>('notes');


}