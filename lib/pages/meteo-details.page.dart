import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class MeteoDetailsPage extends StatefulWidget {
  final String ville;
  MeteoDetailsPage(this.ville);

  @override
  State<MeteoDetailsPage> createState() => _MeteoDetailsPageState();
}

class _MeteoDetailsPageState extends State<MeteoDetailsPage> {
  var meteoData;
  bool _isLoading = true;

  // Fonction pour obtenir l'icône et sa couleur selon la météo
  Map<String, dynamic> _getWeatherIcon(String weatherMain) {
    weatherMain = weatherMain.toLowerCase();

    if (weatherMain.contains('clear')) {
      return {
        'icon': Icons.wb_sunny,
        'color': Colors.amber,
        'bgColor': Colors.amber.withOpacity(0.2)
      };
    } else if (weatherMain.contains('cloud')) {
      return {
        'icon': Icons.cloud,
        'color': Colors.grey[400],
        'bgColor': Colors.grey.withOpacity(0.2)
      };
    } else if (weatherMain.contains('rain')) {
      return {
        'icon': Icons.umbrella,
        'color': Colors.lightBlue[300],
        'bgColor': Colors.blue.withOpacity(0.2)
      };
    } else if (weatherMain.contains('snow')) {
      return {
        'icon': Icons.ac_unit,
        'color': Colors.lightBlue[100],
        'bgColor': Colors.lightBlue.withOpacity(0.2)
      };
    } else if (weatherMain.contains('thunder') || weatherMain.contains('storm')) {
      return {
        'icon': Icons.flash_on,
        'color': Colors.yellow[700],
        'bgColor': Colors.yellow.withOpacity(0.2)
      };
    } else if (weatherMain.contains('wind')) {
      return {
        'icon': Icons.air,
        'color': Colors.blueGrey[300],
        'bgColor': Colors.blueGrey.withOpacity(0.2)
      };
    } else if (weatherMain.contains('fog') || weatherMain.contains('mist')) {
      return {
        'icon': Icons.cloud_queue,
        'color': Colors.grey[300],
        'bgColor': Colors.grey.withOpacity(0.2)
      };
    } else {
      return {
        'icon': Icons.wb_cloudy,
        'color': Colors.grey[300],
        'bgColor': Colors.grey.withOpacity(0.2)
      };
    }
  }

  @override
  void initState() {
    super.initState();
    initializeDateFormatting('fr_FR').then((_) {
      getMeteoData(widget.ville);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text('Météo - ${widget.ville}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blueGrey[800],
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: _isLoading
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
            ),
            SizedBox(height: 16),
            Text("Chargement des données météo...",
                style: TextStyle(fontSize: 16, color: Colors.white70)),
          ],
        ),
      )
          : ListView.builder(
        padding: EdgeInsets.all(8),
        itemCount: meteoData['list'].length,
        itemBuilder: (context, index) {
          final item = meteoData['list'][index];
          final temp = (item['main']['temp'] - 273.15).toStringAsFixed(1);
          final weatherMain = item['weather'][0]['main'];
          final weatherDesc = item['weather'][0]['description'];
          final iconData = _getWeatherIcon(weatherMain);

          final dateTime = DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000);
          final formattedDate = DateFormat('EEEE - dd/MM/yyyy', 'fr_FR').format(dateTime);
          final formattedHour = DateFormat('HH:mm').format(dateTime);

          return Card(
            color: Colors.grey[800],
            margin: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                children: [
                  // Icône météo avec fond
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: iconData['bgColor'],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      iconData['icon'],
                      size: 30,
                      color: iconData['color'],
                    ),
                  ),
                  SizedBox(width: 16),
                  // Détails météo
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          formattedDate,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '$formattedHour - ${weatherDesc[0].toUpperCase()}${weatherDesc.substring(1)}',
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Température
                  Text(
                    '$temp°C',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _getTempColor(double.parse(temp)),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Fonction pour colorer la température selon sa valeur
  Color _getTempColor(double temp) {
    if (temp > 30) return Colors.red[400]!;
    if (temp > 20) return Colors.orange[400]!;
    if (temp > 10) return Colors.yellow[600]!;
    if (temp > 0) return Colors.lightBlue[300]!;
    return Colors.blue[200]!;
  }

  Future<void> getMeteoData(String ville) async {
    setState(() => _isLoading = true);

    try {
      final url = "https://api.openweathermap.org/data/2.5/forecast?q=$ville&appid=c109c07bc4df77a88c923e6407aef864";
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        setState(() {
          meteoData = json.decode(response.body);
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Erreur: ${response.statusCode} - Impossible de charger les données"),
            backgroundColor: Colors.red[400],
          ),
        );
      }
    } catch (err) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Erreur de connexion: ${err.toString()}"),
          backgroundColor: Colors.red[400],
        ),
      );
    }
  }
}