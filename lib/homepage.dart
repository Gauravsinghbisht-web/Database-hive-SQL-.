import 'package:flutter/material.dart';
import 'package:flutter_application_1/boxses/boxes.dart';
import 'package:flutter_application_1/models/notes_model.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

}

class _HomeScreenState extends State<HomeScreen> {


  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 123, 196, 255),
        title: const Text("Hive Database (noSQL database) "),
      ),
      body: ValueListenableBuilder<Box<NotesModel>>(
        valueListenable: Boxes.getData().listenable(),
        builder: (context, box, _) {

          var data = box.values.toList().cast<NotesModel>();
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    
                    children: [
                      Row(
                        children: [
                      Text(data[index].title.toString(), style: TextStyle(fontSize: 20, fontWeight:FontWeight.w500),),
                      Spacer(),
                      Icon(Icons.edit),
                      InkWell(
                        onTap: () {
                          delete(data[index]);
                        },
                        child: Icon(Icons.delete , 
                        color:Colors.red)),
                      SizedBox(width: 25),
                        ],
                      ),
                    
                      Text(data[index].description.toString(), style: TextStyle(fontSize:18, fontWeight: FontWeight.w300),),                      
                    ],
                  ),
                ),
              );
            },
          );
        },
),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showMyDialog();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
  Future<void> _showMyDialog() async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Notes"),
          content: SingleChildScrollView(
            child: Column(
              children: [

                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    hintText: "Enter title",
                    border: OutlineInputBorder(),
                  )),
                const SizedBox(height: 20),
                TextFormField(

                  controller: descriptionController,
                  decoration: const InputDecoration(
                    hintText: "Enter description",
                    border: OutlineInputBorder(),
                  )),
              ],
            ),),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);},
              child: const Text("Cancel")),

            TextButton(
              onPressed: () {
                final data = NotesModel(
                  title: titleController.text,
                  description: descriptionController.text);

                final box = Boxes.getData();
                box.add(data);
                data.save();
                titleController.clear();
                descriptionController.clear();
                Navigator.pop(context);
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  void delete(NotesModel notesModel) async {
    await notesModel.delete();
    }



Future<void>_editDialog(NotesModel notesModel, String title, String description) async {
       
       titleController.text = title;
       descriptionController.text = description;

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Notes"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    hintText: "Enter title",
                    border: OutlineInputBorder(),
                  )),
                const SizedBox(height: 20),
                TextFormField(

                  controller: descriptionController,
                  decoration: const InputDecoration(
                    hintText: "Enter description",
                    border: OutlineInputBorder(),
                  )),
              ],
            ),),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);},
              child: const Text("Cancel")),

            TextButton(
              onPressed: () {
                
                Navigator.pop(context);
              },
              child: const Text("Edit"),
            ),
          ],
        );
      },
    );
  }

  void edit(NotesModel notesModel) async {
    await notesModel.delete();
    }

  
}