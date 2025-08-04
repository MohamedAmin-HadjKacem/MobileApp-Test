import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voyage/drawer.widget.dart';
import 'package:voyage/pages/theme_provider.dart';

class HomePage extends StatelessWidget {
  static const Color primaryColor = Color(0xFF333333);
  static const Color secondaryColor = Color(0xFF4F4F4F);
  static const Color accentColor = Color(0xFF808080);
  static const Color textColor = Color(0xFFE0E0E0);
  static const Color backgroundColor = Color(0xFF1C1C1C);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      drawer: MyDrawer(),
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text(
          'Accueil',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return Row(
                children: [
                  Icon(
                    themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                    color: textColor,
                  ),
                  Switch(
                    value: themeProvider.isDarkMode,
                    onChanged: (val) => themeProvider.toggleTheme(val),
                    activeColor: Colors.white,
                  ),
                  SizedBox(width: 10),
                ],
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Grille de navigation
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1,
                children: [
                  _navigationTile(context, Icons.cloud, "Météo", '/meteo'),
                  _navigationTile(context, Icons.photo_library, "Galerie", '/gallerie'),
                  _navigationTile(context, Icons.public, "Pays", '/pays'),
                  _navigationTile(context, Icons.contact_mail, "Contact", '/contact'),
                  _navigationTile(context, Icons.settings, "Paramètres", '/parametres'),
                ],
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => _onDeconnecter(context),
              child: Text(
                'Déconnexion',
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navigationTile(
      BuildContext context,
      IconData icon,
      String label,
      String routeName,
      ) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, routeName),
      borderRadius: BorderRadius.circular(12),
      splashColor: accentColor.withOpacity(0.3),
      child: Container(
        decoration: BoxDecoration(
          color: secondaryColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 4,
              offset: Offset(2, 2),
            )
          ],
        ),
        padding: EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: textColor),
            SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onDeconnecter(BuildContext context) async {
    try {
      // Déconnexion de Firebase
      await FirebaseAuth.instance.signOut();

      /*// Optionnel : nettoyage local
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear(); // ou prefs.remove('connecte');*/

      // Redirection vers la page d'inscription
      Navigator.pushNamedAndRemoveUntil(context, '/inscription', (route) => false);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la déconnexion : ${e.toString()}')),
      );
    }
  }
}
