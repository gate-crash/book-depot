import 'dart:ui';

import 'package:bookdepot_client/data/models/server_api_model.dart';
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:bookdepot_client/ui/bookcases/widgets/bookcases_widget.dart';
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
=======
>>>>>>> removing unused imports
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/books/widgets/book_landing.dart';
import 'package:bookdepot_client/ui/books/models/book.dart';
import 'package:bookdepot_client/ui/bookcases/widgets/bookcases_widget_add_book.dart';

class AllBooksGet extends StatefulWidget {
<<<<<<< HEAD
<<<<<<< HEAD
  final String? endpoint;
  final Map<String, dynamic>? payload;
  const AllBooksGet({super.key, this.endpoint, this.payload,});
=======
  const AllBooksGet({super.key});

>>>>>>> fixed get books functionality. separated get books by shelf from get all books
=======
  final String? endpoint;
  final Map<String, dynamic>? payload;
  const AllBooksGet({super.key, this.endpoint, this.payload,});
>>>>>>> fixed all books flow

  @override
  State<AllBooksGet> createState() {
    return _AllBooksGetState();
  }
}

class _AllBooksGetState extends State<AllBooksGet> {
  // Store the future in a state variable so it doesn't refetch on every rebuild
  late Future<Map<String, dynamic>> _dataFuture;

  final ServerApiGet _serverApiService = ServerApiGet();
  
  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
<<<<<<< HEAD
    _dataFuture = _serverApiService.serverDataGet(widget.endpoint!, widget.payload!);
=======
    _dataFuture = _serverApiService.serverDataGet('/books', {});
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
=======
    _dataFuture = _serverApiService.serverDataGet(widget.endpoint!, widget.payload!);
>>>>>>> fixed all books flow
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

        return ScrollConfiguration(
          behavior: const MaterialScrollBehavior().copyWith(
            dragDevices: {...PointerDeviceKind.values},
          ),
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10.0), 
            itemCount: books.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 375.0,
              crossAxisSpacing: 5.0,
              childAspectRatio: 0.7,
              mainAxisSpacing: 5.0,
            ),
            itemBuilder: (context, index) {
              final book = books[index];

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
<<<<<<< HEAD
                          book['thumbnail_filename'] != null && book['thumbnail_filename'].isNotEmpty
                              ? 'assets/images/books/${book['thumbnail_filename']}'
                              : 'assets/images/bookcase.png',
=======
                          'assets/images/odyssey.jpg',
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
=======
                          'assets/images/bookcase.png',
>>>>>>> updating placeholder images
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