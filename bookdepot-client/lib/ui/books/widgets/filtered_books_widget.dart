import 'dart:ui';

import 'package:bookdepot_client/data/models/server_api_model.dart';
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:bookdepot_client/ui/bookcases/widgets/bookcases_widget.dart';
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
>>>>>>> removing unused imports
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/books/widgets/book_landing.dart';
import 'package:bookdepot_client/ui/books/models/book.dart';
import 'package:bookdepot_client/ui/bookcases/widgets/bookcases_widget_add_book.dart';

class FilteredBooksGet extends StatefulWidget {
  final String? endpoint;
<<<<<<< HEAD
<<<<<<< HEAD
  final String? authorId;
  const FilteredBooksGet({super.key, this.endpoint, this.authorId,});
=======
  final Map<String, dynamic>? payload;
  const FilteredBooksGet({super.key, this.endpoint, this.payload,});
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
  final String? authorId;
  const FilteredBooksGet({super.key, this.endpoint, this.authorId,});
>>>>>>> author landing page now shows books by author

  @override
  State<FilteredBooksGet> createState() {
    return _FilteredBooksGetState();
  }
}

class _FilteredBooksGetState extends State<FilteredBooksGet> {
  // Store the future in a state variable so it doesn't refetch on every rebuild
  late Future<Map<String, dynamic>> _dataFuture;

  final ServerApiGet _serverApiService = ServerApiGet();
  
  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
<<<<<<< HEAD
    _dataFuture = _serverApiService.serverDataGet(widget.endpoint!, {});
=======
    _dataFuture = _serverApiService.serverDataGet(widget.endpoint!, widget.payload!);
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
    _dataFuture = _serverApiService.serverDataGet(widget.endpoint!, {});
>>>>>>> author landing page now shows books by author
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.large(
        onPressed: ()
        {Navigator.push(
            context,
              MaterialPageRoute<void>(
                      builder: (context) => BookcasesGetAddFlow(
                      ),
              )
                  );
                  },
                  child: const Icon(Icons.add)
                  ),
      body: FutureBuilder<Map<String, dynamic>>(
      future: _dataFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!['books'] == null) {
          return const Center(child: Text('No data available'));
        }
        final books = snapshot.data!['books'] as List<dynamic>;
<<<<<<< HEAD
<<<<<<< HEAD
        final authorId = widget.authorId;
        final filteredBooks = books.where((book) {
  final filteredBookMap = book as Map<String, dynamic>;
  return filteredBookMap['author'] == authorId;
=======
        final filteredBooks = books.where((book) {
  final filteredBookMap = book as Map<String, dynamic>;
  return filteredBookMap['title'] == 'Grey';
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
        final authorId = widget.authorId;
        final filteredBooks = books.where((book) {
  final filteredBookMap = book as Map<String, dynamic>;
  return filteredBookMap['author'] == authorId;
>>>>>>> author landing page now shows books by author
}).toList();

        return ScrollConfiguration(
          behavior: const MaterialScrollBehavior().copyWith(
            dragDevices: {...PointerDeviceKind.values},
          ),
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10.0), 
            itemCount: filteredBooks.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 375.0,
              crossAxisSpacing: 5.0,
              childAspectRatio: 0.7,
              mainAxisSpacing: 5.0,
            ),
            itemBuilder: (context, index) {
              final book = filteredBooks[index];

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => BookLandingPage(
                        book: Book.fromJson(book),
                      ),
                    ),
                  );
                },
                child: Container(
                  color: const Color.fromARGB(255, 69, 140, 199),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Image.asset(
<<<<<<< HEAD
<<<<<<< HEAD
                          book['thumbnail_filename'] != null && book['thumbnail_filename'].isNotEmpty
                              ? 'assets/images/books/${book['thumbnail_filename']}'
                              : 'assets/images/bookcase.png',
=======
                          'assets/images/bookcase.png',
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
                          book['thumbnail_filename'] != null && book['thumbnail_filename'].isNotEmpty
                              ? 'assets/images/books/${book['thumbnail_filename']}'
                              : 'assets/images/bookcase.png',
>>>>>>> major functionality added for book add. refactoring needed
                          fit: BoxFit.fill,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          book['title'],
                        ),
                      ),
<<<<<<< HEAD
<<<<<<< HEAD
                      
=======
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
                      
>>>>>>> author landing page now shows books by author
                    ],
                  ),
                )
                              );
            },
          )
        );
      },
      ),
    );
  }
}