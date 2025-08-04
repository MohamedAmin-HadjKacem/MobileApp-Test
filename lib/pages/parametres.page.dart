import 'package:flutter/material.dart';
import 'package:voyage/drawer.widget.dart';

class ParametresPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      //drawer: MyDrawer(),
      appBar: AppBar(
        title: Text('Paramètres',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black, // Texte noir pour contraster avec fond blanc
          ),
        ),
        backgroundColor: Colors.white, // Bannière blanche
        elevation: 1, // Légère ombre pour la distinction
        iconTheme: IconThemeData(color: Colors.black), // Icône de retour en noir
      ),
      body: Center(
        child: Text(
          'Page Paramètres',
          style: TextStyle(
            fontSize: 24,
            color: Colors.grey[300], // texte clair
          ),
        ),
      ),
    );
  }
}
