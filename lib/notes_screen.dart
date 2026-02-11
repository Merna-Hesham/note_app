import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:note_app/add_edit_note_screen.dart';
import 'package:note_app/note_model.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final Box<Note> notesBox = Hive.box<Note>('notesBox');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[50],
        centerTitle: true,
        title: Text(
          'My Notes',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.purple,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple[50],
        onPressed: () async{
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddEditNoteScreen()),
          );
          setState(() {});
        },
        child: Icon(
          Icons.add,
          size: 40,
          color: Colors.purple,
        ),
      ),
      body: notesBox.isEmpty?
      Center(
        child: Text(
          'No Notes Yet!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.purple[400],
          ),
        ),
      ) :
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: notesBox.length,
          itemBuilder: (context, index){
            final note = notesBox.getAt(index)!;

            return Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(5),
              ),
              color: Colors.purple[100],
              shadowColor: Colors.purple[700],
              child: ListTile(
                onTap: () async{
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddEditNoteScreen(
                      note: note,
                      index: index,
                    ))
                  );
                  setState(() {});
                },
                tileColor: Colors.purple[100],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5),
                ),
                leading: Icon(
                  Icons.notes_rounded,
                  size: 28,
                  color: Colors.purple[700],
                ),
                title: Text(
                  note.title,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
                subtitle: Text(
                  note.content,
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.purple[400],
                  ),
                ),
                trailing: IconButton(
                    onPressed: (){
                      notesBox.deleteAt(index);
                      setState(() {});
                    },
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: 28,
                      color: Colors.purple[700],
                    )
                ),
              ),
            );
            },
        ),
      ),
    );
  }
}
