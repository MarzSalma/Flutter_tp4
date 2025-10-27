// lib/ui/scol_list_dialog.dart
import 'package:flutter/material.dart';

import '../models/models/ScoList.dart';
import '../util/dbuse.dart';

class ScolListDialog {
  final txtNonClass = TextEditingController();
  final txtNbreEtud = TextEditingController();

  Widget buildDialog(BuildContext context, ScolList list, bool isNew) {
    dbuse helper = dbuse();

    if (!isNew) {
      txtNonClass.text = list.nomClass;
      txtNbreEtud.text = list.nbreEtud.toString();
    } else {
      txtNonClass.clear();
      txtNbreEtud.clear();
    }

    return AlertDialog(
      title: Text(isNew ? 'Nouvelle classe' : 'Modifier classe'),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
      content: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            TextField(
              controller: txtNonClass,
              decoration: InputDecoration(hintText: 'Nom de la classe'),
            ),
            TextField(
              controller: txtNbreEtud,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: 'Nombre d\'étudiants'),
            ),
            ElevatedButton(
              child: Text('Sauvegarder'),
              onPressed: () async {
                list.nomClass = txtNonClass.text;
                list.nbreEtud = int.tryParse(txtNbreEtud.text) ?? 0;
                if (isNew) {
                  await helper.insertClass(list);
                } else {
                  await helper.insertClass(list); // update via replace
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