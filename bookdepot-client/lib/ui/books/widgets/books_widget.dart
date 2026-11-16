import 'package:bookdepot_client/data/models/server_api_model.dart';
import 'package:flutter/material.dart';
<<<<<<< HEAD
<<<<<<< HEAD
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
=======
import 'package:bookdepot_client/ui/books/widgets/book_landing.dart';
import 'package:bookdepot_client/ui/books/models/book.dart';
import 'package:bookdepot_client/ui/authors/models/authors.dart';
=======
>>>>>>> refactoring
import 'package:bookdepot_client/ui/bookcases/widgets/bookcases_widget_add_book.dart';
import 'package:bookdepot_client/ui/books/widgets/book_add_widget.dart';
import 'package:bookdepot_client/ui/books/widgets/books_grid.dart';

class BooksGet extends StatefulWidget {
  BooksGet({super.key, this.endpoint, this.payload, this.shelfId = ''});
  final String? endpoint;
  final Map<String, dynamic>? payload;
<<<<<<< HEAD
  const AllBooksGet({super.key, this.endpoint, this.payload,});
>>>>>>> added book cover functionality. refactored books and all books widget into one

  final String shelfId;
  
=======
  final String shelfId;
<<<<<<< HEAD
  BooksGet({super.key, this.endpoint, this.payload, this.shelfId = ''});

  final ServerApiGet _serverApiService = ServerApiGet();
>>>>>>> updated booksget
=======
>>>>>>> added authors get api calls to books widget and book landing
  @override
  State<BooksGet> createState() {
    return _BooksGetState();
  }
}

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
class _BooksGetState extends State<BooksGet> {
=======
class _AllBooksGetState extends State<AllBooksGet> {
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
=======

>>>>>>> added authors get api calls to books widget and book landing
class _BooksGetState extends State<BooksGet> {
>>>>>>> updated booksget
  // Store the future in a state variable so it doesn't refetch on every rebuild
<<<<<<< HEAD
  late Future<Map<String, dynamic>> _dataFuture;
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
=======
  late Future<List<Map<String, dynamic>>> _dataFuture;
>>>>>>> added authors get api calls to books widget and book landing

class _BooksGetState extends State<BooksGet> {
  // Store the future in a state variable so it doesn't refetch on every rebuild
  late Future<List<Map<String, dynamic>>> _dataFuture;
  final ServerApiGet _serverApiService = ServerApiGet();
  final ServerApiGet _serverApiServerAuthor = ServerApiGet();
  
  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final bookGetCall = _serverApiService.serverDataGet(widget.endpoint!, widget.payload!);
    final authorGetCall = _serverApiServerAuthor.serverDataGet('/authors', {});
    _dataFuture = Future.wait([bookGetCall, authorGetCall]);
=======
    _dataFuture = _serverApiService.serverDataGet('/shelf/get-books', {"shelf": widget.shelfId});
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
=======
    _dataFuture = _serverApiService.serverDataGet(widget.endpoint!, widget.payload!);
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
    final bookGetCall = _serverApiService.serverDataGet(widget.endpoint!, widget.payload!);
    final authorGetCall = _serverApiServerAuthor.serverDataGet('/authors', {});
    _dataFuture = Future.wait([bookGetCall, authorGetCall]);
>>>>>>> added authors get api calls to books widget and book landing
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.large(
<<<<<<< HEAD
  onPressed: () async {
=======
  onPressed: () {
>>>>>>> updated booksget
    if (widget.payload == null || widget.payload!.isEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (context) => BookcasesGetAddFlow(),
        ),
      );
    } else {
<<<<<<< HEAD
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
=======
      Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (context) => BookAdd(shelfId: widget.shelfId),
        ),
      );
>>>>>>> updated booksget
    }
  },
  child: const Icon(Icons.add),
),
<<<<<<< HEAD
<<<<<<< HEAD
      body: FutureBuilder<List<Map<String, dynamic>>>(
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
=======
>>>>>>> updated booksget
      body: FutureBuilder<Map<String, dynamic>>(
=======
      body: FutureBuilder<List<Map<String, dynamic>>>(
>>>>>>> added authors get api calls to books widget and book landing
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
<<<<<<< HEAD
        final alphabeticalBooksList = [...books]
          ..sort((a, b) => (a['title'] as String? ?? '')
              .toLowerCase()
              .compareTo((b['title'] as String? ?? '').toLowerCase()));
        return BooksGrid(books: alphabeticalBooksList, authors: authors);
        final books = snapshot.data!['books'] as List<dynamic>;
=======
>>>>>>> added authors get api calls to books widget and book landing

<<<<<<< HEAD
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
              final author = authors.firstWhere(
                (author) => author['id'] == book['author'],
              );
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => BookLandingPage(
                        book: Book.fromJson(book),
                        author: Author.fromJson(author)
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
<<<<<<< HEAD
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
=======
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
>>>>>>> added book cover functionality. refactored books and all books widget into one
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
=======
        return BooksGrid(books: books, authors: authors);
>>>>>>> refactoring
      },
      ),
    );
  }
}
