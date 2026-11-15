// ignore_for_file: unused_local_variable

import 'package:bookdepot_client/data/models/mobile_scanner.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/data/models/server_api_model.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:bookdepot_client/ui/books/models/isbn_lookup_model.dart';
import 'package:bookdepot_client/ui/authors/models/author_lookup_model.dart';
=======
>>>>>>> Added filtered books widget for filtered views. Filter needs to be updated to be a paramter passed to it.
=======
import 'package:bookdepot_client/data/models/isbn_lookup_model.dart';
>>>>>>> major functionality added for book add. refactoring needed
=======
import 'package:bookdepot_client/ui/books/models/isbn_lookup_model.dart';
import 'package:bookdepot_client/ui/authors/models/author_lookup_model.dart';
>>>>>>> adding books and authors works now

class BookAdd extends StatefulWidget {
  // Removed the unused 'bookcase' map parameter for cleaner embedding
  final String shelfId;

  // 2. Add it to the constructor as a required parameter
  const BookAdd({super.key, required this.shelfId});

  @override
  State<BookAdd> createState() => _BookAddState();
}

class _BookAddState extends State<BookAdd> {
  final TextEditingController _bookNameInput = TextEditingController();
  final TextEditingController _bookAuthorIdInput = TextEditingController();
  final TextEditingController _isbnInput = TextEditingController();
  String _publishDate = '';
  String _physicalFormat = '';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  final String _bookOpenLibraryId = '';
  String _isbn_13 = '';
  String _isbn_10 = '';
<<<<<<< HEAD
=======
>>>>>>> major functionality added for book add. refactoring needed
=======
  String _isbn_13 = '';
  String _isbn_10 = '';
>>>>>>> adding books and authors works now
=======
=======
>>>>>>> updated booksget
  String _bookOpenLibraryId = '';
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
  final String _bookOpenLibraryId = '';
>>>>>>> refactoring
  
  @override
  void dispose() {
    _bookNameInput.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Book'),
      ),
      body:Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Add a new book',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _isbnInput,
                  decoration: const InputDecoration(
                    hintText: 'Enter ISBN...',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FloatingActionButton.extended(
                heroTag: 'lookup_isbn',
<<<<<<< HEAD
                onPressed: () async {
                final api = IsbnLookupModel();
                final bookData = await api.serverDataGet(_isbnInput.text);
                _bookNameInput.text = bookData['title'] ?? '';
                _publishDate = bookData['publish_date'] ?? '';
                _physicalFormat = bookData['physical_format'] ?? '';
                _bookAuthorIdInput.text = bookData['authors'][0]['key'].split('/').last ?? '';
                var bookOpenLibraryId = bookData['key']?.split('/').last;
                _isbn_13 = bookData['isbn_13'] ?? '';
                _isbn_10 = bookData['isbn_10'] ?? '';
                  if (!context.mounted) return; 
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Looked up: $bookData'),
                      duration: const Duration(seconds: 15), 
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                label: Text('Lookup ISBN'),
                icon: const Icon(Icons.search_sharp),
              ),
              FloatingActionButton.extended(
                heroTag: 'scan_barcode',
=======
>>>>>>> adding books and authors works now
                onPressed: () async {
                final api = IsbnLookupModel();
                final bookData = await api.serverDataGet(_isbnInput.text);
                _bookNameInput.text = bookData['title'] ?? '';
                _publishDate = bookData['publish_date'] ?? '';
                _physicalFormat = bookData['physical_format'] ?? '';
                _bookAuthorIdInput.text = bookData['authors'][0]['key'].split('/').last ?? '';
                var bookOpenLibraryId = bookData['key']?.split('/').last;
                  if (!context.mounted) return; 
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Looked up: $bookData'),
                      duration: const Duration(seconds: 15), 
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                label: Text('Lookup ISBN'),
                icon: const Icon(Icons.search_sharp),
              ),
              FloatingActionButton.extended(
                heroTag: 'scan_barcode',
                onPressed: () async {
                final result = await Navigator.push<String>(
                  context,
                 MaterialPageRoute(
                    builder: (context) => const QRScannerScreen(),
                  ),
                );

                if (result != null) {
          if (!context.mounted) return; 
          _isbnInput.text= result;
          final api = IsbnLookupModel();
          final bookData = await api.serverDataGet(result);
          _bookNameInput.text = bookData['title'] ?? '';
          _publishDate = bookData['publish_date'] ?? '';
          _physicalFormat = bookData['physical_format'] ?? '';
          _bookAuthorIdInput.text = bookData['authors'][0]['key'].split('/').last ?? '';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          var bookOpenLibraryId = bookData['key']?.split('/').last;

                  if (!context.mounted) return; 
                  
=======
          var isbn_13 = bookData['isbn_13'] ?? '';
          var isbn_10 = bookData['isbn_10'] ?? '';
=======
>>>>>>> major functionality added for book add. refactoring needed
=======
          var isbn_13 = bookData['isbn_13'] ?? '';
          var isbn_10 = bookData['isbn_10'] ?? '';
>>>>>>> adding books and authors works now
         
=======
          var bookOpenLibraryId = bookData['key']?.split('/').last;

>>>>>>> added book cover functionality. refactored books and all books widget into one
                  if (!context.mounted) return; 
>>>>>>> Isbnlookup (#25)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Scanned: $result'),
<<<<<<< HEAD
<<<<<<< HEAD
                      duration: const Duration(seconds: 2), 
=======
                      duration: const Duration(seconds: 1), 
>>>>>>> major functionality added for book add. refactoring needed
=======
                      duration: const Duration(seconds: 2), 
>>>>>>> adding books and authors works now
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Looked up: $bookData'),
<<<<<<< HEAD
<<<<<<< HEAD
                      duration: const Duration(seconds: 5), 
=======
                      duration: const Duration(seconds: 15), 
>>>>>>> major functionality added for book add. refactoring needed
=======
                      duration: const Duration(seconds: 5), 
>>>>>>> adding books and authors works now
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
                },
                label: Text('Scan Bar Code'),
                icon: const Icon(Icons.qr_code_scanner_outlined),
              ),
            ],

          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _bookNameInput,
                  decoration: const InputDecoration(
                    hintText: 'Book Title',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
              Expanded(
                child: TextField(
                  controller: _bookAuthorIdInput,
                  decoration: const InputDecoration(
                    hintText: 'Author ID...',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              IconButton.filled(
                icon: const Icon(Icons.add),
                onPressed: () async {
                  final bookName = _bookNameInput.text.trim();
                  final bookAuthor = _bookAuthorIdInput.text.trim();
                  final api = ServerApiPost();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  final isbn = _isbnInput.text.trim();
                  final authorApi = AuthorLookupModel();
                  final authorData = await authorApi.serverDataGet(bookAuthor);
                  final bookOpenLibraryId = _bookOpenLibraryId;
                  final authorName = authorData['name'] ?? '';
                  final response2 = await api('/author/add', {'first_name': authorName, 'id': bookAuthor});
                  final bookThumbnailPath = 'https://covers.openlibrary.org/b/isbn/$isbn-M.jpg';
                  final response1 = await api('/book/add', {'title': bookName, 'author': bookAuthor, 'shelf': widget.shelfId, 'isbn': isbn, 'publish_date': _publishDate, 'format': _physicalFormat, 'thumbnail_filename': bookThumbnailPath, });
=======
                  // ignore: unused_local_variable
                  final response1 = await api('/book/add', {'title': bookName, 'author': bookAuthor, 'shelf': widget.shelfId, 'isbn': isbn, 'publish_date': _publishDate, 'format': _physicalFormat});
>>>>>>> major functionality added for book add. refactoring needed
=======
                  final isbn_13 = _isbn_13;
                  final isbn_10 = _isbn_10;
                  final response1 = await api('/book/add', {'title': bookName, 'author': bookAuthor, 'shelf': widget.shelfId, 'isbn': isbn_13, 'publish_date': _publishDate, 'format': _physicalFormat});
                  final author_api = AuthorLookupModel();
                  final authorData = await author_api.serverDataGet(bookAuthor);
<<<<<<< HEAD
                  final authorFirstName = authorData['name'] ?? '';
                  final authorLastName = authorData['name'] ?? '';
                  final response2 = await api('/author/add', {'first_name': authorFirstName, 'last_name': authorLastName, 'id': bookAuthor});
>>>>>>> adding books and authors works now
=======
                  final authorName = authorData['name'] ?? '';
                  final response2 = await api('/author/add', {'first_name': authorName, 'id': bookAuthor});
>>>>>>> adding author cover functionality. changing author fullname logic to only use firstname righ tnow.
=======
                  final isbn = _isbnInput.text.trim();
                  final authorApi = AuthorLookupModel();
                  final authorData = await authorApi.serverDataGet(bookAuthor);
                  final bookOpenLibraryId = _bookOpenLibraryId;
                  final authorName = authorData['name'] ?? '';
                  final response2 = await api('/author/add', {'first_name': authorName, 'id': bookAuthor});
                  final bookThumbnailPath = 'https://covers.openlibrary.org/b/isbn/$isbn-M.jpg';
                  final response1 = await api('/book/add', {'title': bookName, 'author': bookAuthor, 'shelf': widget.shelfId, 'isbn': isbn, 'publish_date': _publishDate, 'format': _physicalFormat, 'thumbnail_filename': bookThumbnailPath, });

>>>>>>> added book cover functionality. refactored books and all books widget into one
                  if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Added "$bookName" - successfully!')),
                  );
                  if (!mounted) return;
Navigator.pop(context, true);
                  _bookNameInput.clear();
                }
                },
              ),
            ],

          ),
        ),
      ],
      )
    );
  }
}
