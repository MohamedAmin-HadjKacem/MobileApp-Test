import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:voyage/pages/theme_provider.dart';
import 'firebase_options.dart';
import 'pages/theme_provider.dart';
import 'pages/home.page.dart';
import 'pages/authentification.page.dart';
import 'pages/inscription.page.dart';
import 'pages/pays.page.dart';
import 'pages/parametres.page.dart';
import 'pages/meteo.page.dart';
import 'pages/gallerie.page.dart';
import 'pages/contact.page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  final routes = {
    '/inscription': (context) => InscriptionPage(),
    '/connexion': (context) => AuthentificationPage(),
    '/home': (context) => HomePage(),
    '/pays': (context) => PaysPage(),
    '/parametres': (context) => ParametresPage(),
    '/meteo': (context) => MeteoPage(),
    '/gallerie': (context) => GalleriePage(),
    '/contact': (context) => ContactPage(),
  };

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      routes: routes,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) return HomePage();
          return AuthentificationPage();
        },
      ),
    );
  }
}
