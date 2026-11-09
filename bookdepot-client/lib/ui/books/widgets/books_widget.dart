import 'package:bookdepot_client/data/models/server_api_model.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/bookcases/widgets/bookcases_widget_add_book.dart';
import 'package:bookdepot_client/ui/books/widgets/book_add_widget.dart';
import 'package:bookdepot_client/ui/books/widgets/books_grid.dart';

class BooksGet extends StatefulWidget {
<<<<<<< HEAD
  BooksGet({super.key, this.endpoint, this.payload});
  final String? endpoint;
  final Map<String, dynamic>? payload;
  const BooksGet({super.key, required this.shelfId});
=======
  const BooksGet({super.key, required this.shelfId});

  final String shelfId;
>>>>>>> fixed get books functionality. separated get books by shelf from get all books

  final String shelfId;
  
  @override
  State<BooksGet> createState() {
    return _BooksGetState();
  }
}

<<<<<<< HEAD
=======
class _BooksGetState extends State<BooksGet> {
  // Store the future in a state variable so it doesn't refetch on every rebuild
  late Future<Map<String, dynamic>> _dataFuture;
>>>>>>> fixed get books functionality. separated get books by shelf from get all books

class _BooksGetState extends State<BooksGet> {
  // Store the future in a state variable so it doesn't refetch on every rebuild
  late Future<List<Map<String, dynamic>>> _dataFuture;
  final ServerApiGet _serverApiService = ServerApiGet();
  final ServerApiGet _serverApiServerAuthor = ServerApiGet();
  
  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
    final bookGetCall = _serverApiService.serverDataGet(widget.endpoint!, widget.payload!);
    final authorGetCall = _serverApiServerAuthor.serverDataGet('/authors', {});
    _dataFuture = Future.wait([bookGetCall, authorGetCall]);
=======
    _dataFuture = _serverApiService.serverDataGet('/shelf/get-books', {"shelf": widget.shelfId});
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.large(
  onPressed: () async {
    if (widget.payload == null || widget.payload!.isEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (context) => BookcasesGetAddFlow(),
        ),
      );
    } else {
      final added = await Navigator.push<bool>(
        context,
        MaterialPageRoute<bool>(
          builder: (context) => BookAdd(shelfId: widget.payload?['shelf']),
        ),
      );
      if (!mounted) return;

        if (added == true) {
          setState(() {
    final bookGetCall = _serverApiService.serverDataGet(widget.endpoint!, widget.payload!);
    final authorGetCall = _serverApiServerAuthor.serverDataGet('/authors', {});
    _dataFuture = Future.wait([bookGetCall, authorGetCall]);
          });
        }
    }
  },
  child: const Icon(Icons.add),
),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        onPressed: ()
        {Navigator.push(
            context,
              MaterialPageRoute<void>(
                builder: (context) => BookAdd(shelfId: widget.shelfId,
                ),
              ),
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
        } else if (!snapshot.hasData || snapshot.data == null || snapshot.data!.isEmpty) {
          return const Center(child: Text('No data available'));
        }
        
        final books = snapshot.data![0]['books'] as List<dynamic>? ?? const [];
        final authors = snapshot.data![1]['authors'] as List<dynamic>? ?? const [];
        final alphabeticalBooksList = [...books]
          ..sort((a, b) => (a['title'] as String? ?? '')
              .toLowerCase()
              .compareTo((b['title'] as String? ?? '').toLowerCase()));
        return BooksGrid(books: alphabeticalBooksList, authors: authors);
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
                          book['thumbnail_filename'] != null && book['thumbnail_filename'].isNotEmpty
                              ? 'assets/images/books/${book['thumbnail_filename']}'
                              : 'assets/images/bookcase.png',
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
