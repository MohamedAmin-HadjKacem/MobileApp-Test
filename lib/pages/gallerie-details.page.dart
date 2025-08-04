import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GallerieDetailsPage extends StatefulWidget {
  final String keyword;

  const GallerieDetailsPage({Key? key, required this.keyword}) : super(key: key);

  @override
  _GallerieDetailsPageState createState() => _GallerieDetailsPageState();
}

class _GallerieDetailsPageState extends State<GallerieDetailsPage> {
  List<dynamic> hits = [];
  int page = 1;
  int perPage = 10;
  int totalPages = 1;
  late ScrollController _scrollController;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
    getGalleryData(widget.keyword);
  }

  void _scrollListener() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      if (page < totalPages && !isLoading) {
        setState(() {
          page++;
        });
        getGalleryData(widget.keyword);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900], // Fond sombre
      appBar: AppBar(
        title: Text(
          'Page $page / $totalPages',
          style: TextStyle(color: Colors.white), // Texte blanc
        ),
        backgroundColor: Colors.grey[800], // AppBar légèrement plus claire
        iconTheme: IconThemeData(color: Colors.white), // Icônes blanches
      ),
      body: hits.isEmpty
          ? Center(
        child: isLoading
            ? CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white))
            : Text(
          'Aucune image trouvée',
          style: TextStyle(color: Colors.white),
        ),
      )
          : ListView.builder(
        controller: _scrollController,
        itemCount: hits.length + (isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < hits.length) {
            final image = hits[index];
            final tags = _extractTags(image);

            return Card(
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              color: Colors.grey[800], // Carte sombre
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    image['webformatURL'],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (tags.isNotEmpty) ...[
                          Text(
                            'Tags:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.white, // Texte blanc
                            ),
                          ),
                          SizedBox(height: 8),
                          Wrap(
                            spacing: 6.0,
                            runSpacing: 4.0,
                            children: tags
                                .map((tag) => Chip(
                              label: Text(
                                tag,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black, // Texte noir sur les chips
                                ),
                              ),
                              backgroundColor: Colors.blue.shade200, // Chips plus claires
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ))
                                .toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          } else {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            );
          }
        },
      ),
    );
  }

  List<String> _extractTags(dynamic image) {
    try {
      final tags = image['tags']?.toString() ?? '';
      return tags.split(',').map((tag) => tag.trim()).where((tag) => tag.isNotEmpty).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> getGalleryData(String keyword) async {
    if (isLoading) return;

    setState(() {
      isLoading = true;
    });

    final url =
        'https://pixabay.com/api/?key=15646595-375eb91b3408e352760ee72c8&q=$keyword&per_page=$perPage&page=$page';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final newHits = data['hits'] as List;
        final totalHits = data['totalHits'] as int;

        setState(() {
          hits.addAll(newHits);
          totalPages = (totalHits / perPage).ceil();
          isLoading = false;
        });
      } else {
        print('Erreur lors du chargement: ${response.statusCode}');
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print('Error: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}