import 'dart:ui';
<<<<<<< HEAD
import 'package:bookdepot_client/data/models/themes.dart';
import 'package:bookdepot_client/data/models/server_api_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
=======

import 'package:bookdepot_client/data/models/server_api_model.dart';
<<<<<<<< HEAD:bookdepot-client/lib/ui/authors/widgets/author_books_widget.dart
import 'package:cached_network_image/cached_network_image.dart';
========
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:bookdepot_client/ui/bookcases/widgets/bookcases_widget.dart';
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
>>>>>>> removing unused imports
>>>>>>>> added book cover functionality. refactored books and all books widget into one:bookdepot-client/lib/ui/books/widgets/filtered_books_widget.dart
>>>>>>> added book cover functionality. refactored books and all books widget into one
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/books/widgets/book_landing.dart';
import 'package:bookdepot_client/ui/books/models/book.dart';
import 'package:bookdepot_client/ui/bookcases/widgets/bookcases_widget_add_book.dart';
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:bookdepot_client/ui/authors/models/authors.dart';

class FilteredBooksGet extends StatefulWidget {
  final String? endpoint;
  final String? authorId;

  final Author author;
  const FilteredBooksGet({super.key, this.endpoint, this.authorId, required this.author});
=======
=======
import 'package:bookdepot_client/ui/authors/models/authors.dart';
>>>>>>> added authors get api calls to books widget and book landing

class FilteredBooksGet extends StatefulWidget {
  final String? endpoint;
<<<<<<< HEAD
<<<<<<< HEAD
  final String? authorId;
<<<<<<< HEAD
  const FilteredBooksGet({super.key, this.endpoint, this.authorId,});
=======
  final Map<String, dynamic>? payload;
  const FilteredBooksGet({super.key, this.endpoint, this.payload,});
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
  final String? authorId;
  const FilteredBooksGet({super.key, this.endpoint, this.authorId,});
>>>>>>> author landing page now shows books by author
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======

  final Author author;
  const FilteredBooksGet({super.key, this.endpoint, this.authorId, required this.author});
>>>>>>> added authors get api calls to books widget and book landing

  @override
  State<FilteredBooksGet> createState() {
    return _FilteredBooksGetState();
  }
}

class _FilteredBooksGetState extends State<FilteredBooksGet> {
  // Store the future in a state variable so it doesn't refetch on every rebuild
<<<<<<< HEAD
<<<<<<< HEAD
  late Future<List<Map<String, dynamic>>> _dataFuture;

final ServerApiGet _serverApiService = ServerApiGet();
  final ServerApiGet _serverApiServerAuthor = ServerApiGet();
=======
  late Future<Map<String, dynamic>> _dataFuture;

  final ServerApiGet _serverApiService = ServerApiGet();
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
  late Future<List<Map<String, dynamic>>> _dataFuture;

final ServerApiGet _serverApiService = ServerApiGet();
  final ServerApiGet _serverApiServerAuthor = ServerApiGet();
>>>>>>> added authors get api calls to books widget and book landing
  
  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
<<<<<<< HEAD
    final bookGetCall = _serverApiService.serverDataGet(widget.endpoint!, {});
    final authorGetCall = _serverApiServerAuthor.serverDataGet('/authors', {});
    _dataFuture = Future.wait([bookGetCall, authorGetCall]);
  }
=======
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

>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
    final bookGetCall = _serverApiService.serverDataGet(widget.endpoint!, {});
    final authorGetCall = _serverApiServerAuthor.serverDataGet('/authors', {});
    _dataFuture = Future.wait([bookGetCall, authorGetCall]);
  }
>>>>>>> added authors get api calls to books widget and book landing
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
<<<<<<< HEAD
<<<<<<< HEAD
      body: FutureBuilder<List<Map<String, dynamic>>>(
=======
      body: FutureBuilder<Map<String, dynamic>>(
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
      body: FutureBuilder<List<Map<String, dynamic>>>(
>>>>>>> added authors get api calls to books widget and book landing
      future: _dataFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
<<<<<<< HEAD
<<<<<<< HEAD
        } else if (!snapshot.hasData || snapshot.data![0]['books'] == null) {
          return const Center(child: Text('No data available'));
        }
        final books = snapshot.data![0]['books'] as List<dynamic>;
        final authorId = widget.authorId;
        final filteredBooks = books.where((book) {
        final filteredBookMap = book as Map<String, dynamic>;
        return filteredBookMap['author'] == authorId;
      }).toList();
=======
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
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
        } else if (!snapshot.hasData || snapshot.data![0]['books'] == null) {
          return const Center(child: Text('No data available'));
        }
        final books = snapshot.data![0]['books'] as List<dynamic>;
        final authors = snapshot.data![1]['authors'] as List<dynamic>;
        final authorId = widget.authorId;
        final filteredBooks = books.where((book) {
        final filteredBookMap = book as Map<String, dynamic>;
        return filteredBookMap['author'] == authorId;
      }).toList();
>>>>>>> added authors get api calls to books widget and book landing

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
               final author = authors[index];

<<<<<<< HEAD
              return ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                clipBehavior: Clip.antiAlias,
                child: GestureDetector(
=======
              return GestureDetector(
>>>>>>> added book cover functionality. refactored books and all books widget into one
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => BookLandingPage(
                        book: Book.fromJson(book),
<<<<<<< HEAD
<<<<<<< HEAD
                        author: widget.author,
=======
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
                        author: Author.fromJson(author),
>>>>>>> added authors get api calls to books widget and book landing
                      ),
                    ),
                  );
                },
                child: Container(
<<<<<<< HEAD
                  color: AppColors.gridBackground,
=======
                  color: const Color.fromARGB(255, 69, 140, 199),
>>>>>>> added book cover functionality. refactored books and all books widget into one
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
<<<<<<< HEAD
=======
<<<<<<<< HEAD:bookdepot-client/lib/ui/authors/widgets/author_books_widget.dart
>>>>>>> added book cover functionality. refactored books and all books widget into one
                        child: CachedNetworkImage(
                                  imageUrl: book['thumbnail_filename'] ?? '',
                                  fit: BoxFit.fill,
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
                                )
<<<<<<< HEAD
=======
========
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
>>>>>>>> added book cover functionality. refactored books and all books widget into one:bookdepot-client/lib/ui/books/widgets/filtered_books_widget.dart
>>>>>>> added book cover functionality. refactored books and all books widget into one
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          book['title'],
                        ),
                      ),
<<<<<<< HEAD
                      
                    ],
                  ),
                )
                )
=======
<<<<<<< HEAD
<<<<<<< HEAD
                      
=======
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
                      
>>>>>>> author landing page now shows books by author
                    ],
                  ),
                )
>>>>>>> added book cover functionality. refactored books and all books widget into one
                              );
            },
          )
        );
      },
      ),
    );
  }
}