// lib/ui/list_student_dialog.dart
import 'package:flutter/material.dart';
import '../models/models/ListEtudiants.dart';
import '../util/dbuse.dart';

class ListStudentDialog {
  final txtNom = TextEditingController();
  final txtPrenom = TextEditingController();
  final txtdatNais = TextEditingController();

  Widget buildAlert(BuildContext context, ListEtudiants student, bool isNew) {
    dbuse helper = dbuse();

    if (!isNew) {
      txtNom.text = student.nom;
      txtPrenom.text = student.prenom;
      txtdatNais.text = student.datNais;
    } else {
      txtNom.clear();
      txtPrenom.clear();
      txtdatNais.clear();
    }

    return AlertDialog(
      title: Text(isNew ? 'Nouvel étudiant' : 'Modifier étudiant'),
      content: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            TextField(controller: txtNom, decoration: InputDecoration(hintText: 'Nom')),
            TextField(controller: txtPrenom, decoration: InputDecoration(hintText: 'Prénom')),
            TextField(controller: txtdatNais, decoration: InputDecoration(hintText: 'Date de naissance (dd-MM-yyyy)')),
            ElevatedButton(
              child: Text('Sauvegarder'),
              onPressed: () async {
                student.nom = txtNom.text;
                student.prenom = txtPrenom.text;
                student.datNais = txtdatNais.text;
                if (isNew) {
                  await helper.insertEtudiants(student);
                } else {
                  await helper.insertEtudiants(student);
                }
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}