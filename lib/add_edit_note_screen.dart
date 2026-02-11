import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:note_app/notes_screen.dart';
import 'note_model.dart';

class AddEditNoteScreen extends StatefulWidget {
  final Note? note;
  final int? index;
  const AddEditNoteScreen({super.key, this.note, this.index});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final Box<Note> notesBox = Hive.box('notesBox');

  void saveNote(){
    if(widget.note == null){
      notesBox.add(
        Note(
            title: titleController.text,
            content: contentController.text
        )
      );
    }
    else{
      notesBox.putAt(
          widget.index!,
          Note(
              title: titleController.text,
              content: contentController.text
          )
      );
    }
    Navigator.pop(context);
  }

  @override
  void initState(){
    super.initState();
    if(widget.note != null){
      titleController.text = widget.note!.title;
      contentController.text = widget.note!.content;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[50],
        leading: GestureDetector(
          onTap: (){
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios_rounded,
            size: 30,
            color: Colors.purple,
          ),
        ),
        centerTitle: true,
        title: Text(
          widget.note == null ? 'Add New Note' : 'Edit Existing Note',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.purple,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.purple[300],
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.purple[50],
                labelText: 'Note Title',
                labelStyle: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
                hintText: "Enter your note's title",
                hintStyle: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple[300],
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    color: Colors.purple,
                    width: 2
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    color: Colors.purple,
                    width: 2
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    color: Colors.purple,
                    width: 2
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 20,
            ),

            TextField(
              controller: contentController,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.purple[300],
              ),
              maxLines: 8,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.purple[50],
                labelText: 'Note Content',
                labelStyle: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
                hintText: 'Enter your content',
                hintStyle: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple[300],
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    color: Colors.purple,
                    width: 2
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    color: Colors.purple,
                    width: 2
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    color: Colors.purple,
                    width: 2
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 40,
            ),

            ElevatedButton(
                onPressed: saveNote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple[50],
                  animationDuration: Duration(seconds: 5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  )
                ),
                child: Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple
                  ),
                ),
            )
          ],
        ),
      ),
    );
  }
}
