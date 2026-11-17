import 'package:bookdepot_client/data/models/server_api_model.dart';
import 'package:bookdepot_client/ui/authors/models/authors.dart';
import 'package:bookdepot_client/ui/authors/widgets/author_add_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/authors/widgets/author_landing.dart';

import 'package:bookdepot_client/ui/authors/widgets/authors_grid.dart';

class AuthorsGet extends StatefulWidget {
  const AuthorsGet({super.key});

  @override
  State<AuthorsGet> createState() {
    return _AuthorsGetState();
  }
}

class _AuthorsGetState extends State<AuthorsGet> {
  // Store the future in a state variable so it doesn't refetch on every rebuild
  late Future<Map<String, dynamic>> _dataFuture;

  final ServerApiGet _serverApiService = ServerApiGet();
  
  @override
  void initState() {
    super.initState();
    _dataFuture = _serverApiService.serverDataGet('/authors', {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.large(onPressed: () async {
        final added = await Navigator.push<bool>(
        context,
        MaterialPageRoute<bool>(
          builder: (context) => AuthorAdd(),
        ),
      );
      if (!mounted) return;
        if (added == true) {
          setState(() {
    _dataFuture = _serverApiService.serverDataGet('/authors', {});
          });
        }
      },
                  child: const Icon(Icons.add)
                  ),
      body:FutureBuilder<Map<String, dynamic>>(
      future: _dataFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!['authors'] == null) {
          return const Center(child: Text('No data available'));
        }

        final authors = snapshot.data!['authors'] as List<dynamic>;
        final alphabeticalAuthorsList = [...authors]
          ..sort((a, b) => (a['first_name'] as String? ?? '')
              .toLowerCase()
              .compareTo((b['first_name'] as String? ?? '').toLowerCase()));
                return ScrollConfiguration(
          behavior: const MaterialScrollBehavior().copyWith(
            dragDevices: {...PointerDeviceKind.values},
          ),
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10.0), 
            itemCount: alphabeticalAuthorsList.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 375.0,
              crossAxisSpacing: 5.0,
              childAspectRatio: 0.7,// Set a fixed height for each grid item
              mainAxisSpacing: 5.0,
            ),
            itemBuilder: (context, index) {
              final author = alphabeticalAuthorsList[index];
              final authorId = author['id'];
          //  final name = author['name']?.toString() ?? '';
              final name = author['first_name']?.toString() ?? '';
              final authorThumbnailPath = 'https://covers.openlibrary.org/a/olid/$authorId-M.jpg';
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => AuthorLandingPage(
                        author: Author.fromJson(author),
                        authorId: authorId,
                      ),
                    ),
                  );
                },
                child: Container(
                  color: const Color.fromARGB(255, 69, 140, 199),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CachedNetworkImage(
                                  imageUrl: authorThumbnailPath,
                                  fit: BoxFit.contain,
                                  width: double.infinity,
                                  placeholder: (context, url) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Image.asset(
                                    'assets/images/bookcase.png',
                                    fit: BoxFit.fill,
                                    width: double.infinity,
                                  ),
                                ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(name,
                        textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                )
                              );
            },
          )
        );
>>>>>>> author landing page added
      },
      )
    );
  }
}
