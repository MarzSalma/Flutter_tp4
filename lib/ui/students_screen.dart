// lib/ui/students_screen.dart
import 'package:flutter/material.dart';
import '../models/models/ListEtudiants.dart';
import '../models/models/ScoList.dart';
import '../util/dbuse.dart';
import 'list_student_dialog.dart';

class StudentsScreen extends StatefulWidget {
  final ScolList scolList;
  StudentsScreen(this.scolList);

  @override
  _StudentsScreenState createState() => _StudentsScreenState(this.scolList);
}

class _StudentsScreenState extends State<StudentsScreen> {
  final ScolList scolList;
  _StudentsScreenState(this.scolList);

  dbuse helper = dbuse();
  List<ListEtudiants>? students;
  ListStudentDialog? dialog;

  @override
  void initState() {
    dialog = ListStudentDialog();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    showData(this.scolList.codClass);
    return Scaffold(
      appBar: AppBar(title: Text(scolList.nomClass)),
      body: ListView.builder(
        itemCount: students?.length ?? 0,
        itemBuilder: (context, index) {
          return Dismissible(
            key: Key(students![index].nom),
            onDismissed: (direction) {
              String name = students![index].nom;
              helper.deleteStudent(students![index]);
              setState(() => students!.removeAt(index));
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$name supprimé")));
            },
            child: ListTile(
              title: Text(students![index].nom),
              subtitle: Text('Prénom: ${students![index].prenom} - Né le: ${students![index].datNais}'),
              trailing: IconButton(
                icon: Icon(Icons.edit),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => dialog!.buildAlert(context, students![index], false),
                  ).then((_) => setState(() {}));
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => dialog!.buildAlert(
              context,
              ListEtudiants(0, scolList.codClass, '', '', ''),
              true,
            ),
          ).then((_) => setState(() {}));
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.pink,
      ),
    );
  }

  Future showData(int idList) async {
    await helper.openDb();
    students = await helper.getEtudiants(idList);
    setState(() {});
  }
}