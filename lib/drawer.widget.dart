import 'package:flutter/material.dart';
import 'package:voyage/pages/home.page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: HomePage.backgroundColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: HomePage.primaryColor,
              ),
              accountName: Text(
                'Mohamed Amin',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: HomePage.textColor,
                ),
              ),
              accountEmail: Text(
                'mohamedamin.hadjkacem02@gmail.com',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                ),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage("images/portrait.JPG"),
                radius: 50,
              ),
            ),
            _drawerTile(
              icon: Icons.home,
              title: 'Accueil',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/home');
              },
            ),
            _drawerTile(
              icon: Icons.cloud,
              title: 'Météo',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/meteo');
              },
            ),
            _drawerTile(
              icon: Icons.photo_library,
              title: 'Gallerie',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/gallerie');
              },
            ),
            _drawerTile(
              icon: Icons.public,
              title: 'Pays',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/pays');
              },
            ),
            _drawerTile(
              icon: Icons.contact_mail,
              title: 'Contact',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/contact');
              },
            ),
            _drawerTile(
              icon: Icons.settings,
              title: 'Paramètres',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/parametres');
              },
            ),
            Divider(color: Colors.grey[700]),
            _drawerTile(
              icon: Icons.logout,
              title: 'Déconnexion',
              color: HomePage.accentColor,
              onTap: () {
                Navigator.pop(context);
                // Ajoute ici ta logique de déconnexion si besoin
              },
            ),
          ],
        ),
      ),
    );
  }

  static Widget _drawerTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: color ?? HomePage.secondaryColor,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? HomePage.textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: color ?? Colors.grey[600],
      ),
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      horizontalTitleGap: 12,
    );
  }
}
