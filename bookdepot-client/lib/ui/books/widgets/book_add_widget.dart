import 'package:bookdepot_client/data/models/mobile_scanner.dart';
import 'package:bookdepot_client/data/models/themes.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/data/models/server_api_model.dart';
import 'package:bookdepot_client/ui/books/models/isbn_lookup_model.dart';
import 'package:bookdepot_client/ui/authors/models/author_lookup_model.dart';
import 'package:bookdepot_client/data/widgets/appbar.dart';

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
  final String _bookOpenLibraryId = '';
  
  @override
  void dispose() {
    _bookNameInput.dispose();
    _bookAuthorIdInput.dispose();
    _isbnInput.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BookDepotAppBar(),
      body:Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 16),
        Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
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
          var bookOpenLibraryId = bookData['key']?.split('/').last;
                 
                }
                },
                label: Text('Scan Bar Code'),
                icon: const Icon(Icons.qr_code_scanner_outlined),
              ),

              FloatingActionButton.extended(
                heroTag: 'Add Book',
                onPressed: () async {
                final bookName = _bookNameInput.text.trim();
                  final bookAuthor = _bookAuthorIdInput.text.trim();
                  final api = ServerApiPost();
                  final isbn = _isbnInput.text.trim();
                  final authorApi = AuthorLookupModel();
                  final authorData = await authorApi.serverDataGet(bookAuthor);
                  final bookOpenLibraryId = _bookOpenLibraryId;
                  final authorName = authorData['name'] ?? '';
                  final response2 = await api('/author/add', {'name': authorName, 'id': bookAuthor});
                  final bookThumbnailPath = 'https://covers.openlibrary.org/b/isbn/$isbn-M.jpg';
                  final response1 = await api('/book/add', {'title': bookName, 'author': bookAuthor, 'shelf': widget.shelfId, 'isbn': isbn, 'publish_date': _publishDate, 'format': _physicalFormat, 'thumbnail_filename': bookThumbnailPath, });
                  if (!context.mounted) return; 
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Added "$bookName" - successfully!'),
                      duration: const Duration(seconds: 3), 
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                  Navigator.pop(context, true);
                },
                label: Text('Add'),
                icon: const Icon(Icons.add),
              ),
              FloatingActionButton.extended(
                heroTag: 'Add Multi',
                onPressed: () async {
                final bookName = _bookNameInput.text.trim();
                  final bookAuthor = _bookAuthorIdInput.text.trim();
                  final api = ServerApiPost();
                  final isbn = _isbnInput.text.trim();
                  final authorApi = AuthorLookupModel();
                  final authorData = await authorApi.serverDataGet(bookAuthor);
                  final bookOpenLibraryId = _bookOpenLibraryId;
                  final authorName = authorData['name'] ?? '';
                  final response2 = await api('/author/add', {'name': authorName, 'id': bookAuthor});
                  final bookThumbnailPath = 'https://covers.openlibrary.org/b/isbn/$isbn-M.jpg';
                  final response1 = await api('/book/add', {'title': bookName, 'author': bookAuthor, 'shelf': widget.shelfId, 'isbn': isbn, 'publish_date': _publishDate, 'format': _physicalFormat, 'thumbnail_filename': bookThumbnailPath, });
                  if (!context.mounted) return;
                  _bookNameInput.clear();
                  _bookAuthorIdInput.clear();
                  _isbnInput.clear();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Added "$bookName" - successfully!'),
                      duration: const Duration(seconds: 3), 
                      behavior: SnackBarBehavior.floating,
                    ),
                  );

                },
                label: Text('Add Another'),
                icon: const Icon(Icons.add),
              ),
              FloatingActionButton.extended(
                heroTag: 'Add Another',
                onPressed: () async {
                final bookName = _bookNameInput.text.trim();
                  final bookAuthor = _bookAuthorIdInput.text.trim();
                  final api = ServerApiPost();
                  final isbn = _isbnInput.text.trim();
                  final authorApi = AuthorLookupModel();
                  final authorData = await authorApi.serverDataGet(bookAuthor);
                  final bookOpenLibraryId = _bookOpenLibraryId;
                  final authorName = authorData['name'] ?? '';
                  final response2 = await api('/author/add', {'name': authorName, 'id': bookAuthor});
                  final bookThumbnailPath = 'https://covers.openlibrary.org/b/isbn/$isbn-M.jpg';
                  final response1 = await api('/book/add', {'title': bookName, 'author': bookAuthor, 'shelf': widget.shelfId, 'isbn': isbn, 'publish_date': _publishDate, 'format': _physicalFormat, 'thumbnail_filename': bookThumbnailPath, });
                  if (!context.mounted) return; 
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Added "$bookName" - successfully!'),
                      duration: const Duration(seconds: 3), 
                      behavior: SnackBarBehavior.floating,
                    ),
                  );

                },
                label: Text('Add Another'),
                icon: const Icon(Icons.add),
              ),
            ],

          ),
        SizedBox(height: 8),
        ConstrainedBox(
  constraints: const BoxConstraints(maxWidth: 375),
        child: Row(
            spacing: 8,
            children: [
              Expanded(
                child: TextField(
                  controller: _isbnInput,
                  decoration: InputDecoration(
                    hintText: 'Enter ISBN...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
              FloatingActionButton.small(
                heroTag: 'lookup_isbn',
                child: const Icon(Icons.search),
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
                      content: Text('Looked up ISBN "${_isbnInput.text}" - successfully!'),
                      duration: const Duration(seconds: 2), 
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            ],

          ),
        ),
        SizedBox(height: 16),
        ConstrainedBox(
  constraints: const BoxConstraints(maxWidth: 375),
  child: TextField(
                  controller: _bookNameInput,
                  decoration: InputDecoration(
                    hintText: 'Book Title',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
        ),
        SizedBox(height: 8),
        ConstrainedBox(
  constraints: const BoxConstraints(maxWidth: 375),
  child: TextField(
                  controller: _bookAuthorIdInput,
                  decoration: InputDecoration(
                    hintText: 'Author ID',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
      ],
      )
    );
  }
}