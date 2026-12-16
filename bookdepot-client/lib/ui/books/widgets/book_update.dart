import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/books/models/book.dart';
import 'package:bookdepot_client/ui/authors/models/authors.dart';
import 'package:bookdepot_client/ui/authors/widgets/author_landing.dart';
import 'package:bookdepot_client/data/models/themes.dart';
import 'package:bookdepot_client/data/models/server_api_model.dart';

class BookUpdatePage extends StatefulWidget {
  const BookUpdatePage({super.key, required this.book, required this.author});
  final Book book;
  final Author author;
 
  @override
  State<BookUpdatePage> createState() => _BookUpdateState();
}

class _BookUpdateState extends State<BookUpdatePage> {
  final TextEditingController _bookNameInput = TextEditingController();
  final TextEditingController _bookGenreInput = TextEditingController();
  final TextEditingController _bookFormatInput = TextEditingController();

  @override
  void initState() {
    super.initState();
    _bookNameInput.text = widget.book.title ?? '';
    _bookGenreInput.text = widget.book.genre ?? '';
    _bookFormatInput.text = widget.book.format ?? '';
  }

  @override
  void dispose() {
    _bookNameInput.dispose();
    _bookGenreInput.dispose();
    _bookFormatInput.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final author = widget.author;
    final authorName = author.name as String;
    return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context); // Navigate back to the previous screen
              },
            ),
            title: GestureDetector(
              onTap: () {
                // Pops all screens off the stack until it reaches the root screen
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Book Depot'),
            ),
            centerTitle: true,
            backgroundColor: AppColors.navigationBar,
            foregroundColor: AppColors.childPageHeader,
          ),
          // 3. Place the TabBarView in the body of the Scaffold
          body: Column(
              mainAxisSize: .min,
              children: [
                ListTile(
                  leading: Icon(Icons.book),
                  title: Text(book.title!,),
                  subtitle: GestureDetector(
          onTap: () {
            // Pops all screens off the stack until it reaches the root screen
            Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => AuthorLandingPage(
                    author: author,
                    authorId: author.id,
                  ),
                ),
              );
          },
          child: Text(authorName),
                ),
                      ),
                Flexible(
                child: CachedNetworkImage(
                                  imageUrl: book.thumbnailFilename ?? '',
                                  fit: BoxFit.contain,
                                  width: 250,
                                  placeholder: (context, url) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Image.asset(
                                    'assets/images/bookcase.png',
                                    fit: BoxFit.contain,
                                  ),
                                )
                ),
              SizedBox(height: 16),
              FloatingActionButton.extended(
                heroTag: 'Update Book',
                onPressed: () async {
                final bookName = _bookNameInput.text.trim();
                  final bookGenre = _bookGenreInput.text.trim();
                  final bookPhysicalFormat = _bookFormatInput.text.trim();
                  final api = ServerApiPost();
                  final response1 = await api('/book/update', {'id': book.id, 'title': bookName, 'genre': bookGenre, 'format': bookPhysicalFormat});
                  if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Updated "$bookName" - successfully!')),
                  );
                  if (!mounted) return;
Navigator.pop(context, true);
                  _bookNameInput.clear();
                  _bookGenreInput.clear();
                  _bookFormatInput.clear();
                }
                },
                label: Text('Update Book'),
                icon: const Icon(Icons.update),
              ),
          SizedBox(height: 16),
          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: 
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Text('Title:',
            style: TextStyle(
              fontWeight: FontWeight.w200,
              fontSize: 16,
              )
            ),
            ),
          ),
          ),
          ConstrainedBox(
  constraints: const BoxConstraints(maxWidth: 275),
  child: TextField(
            controller: _bookNameInput,
            readOnly: false,
            decoration: InputDecoration(
              hintText: 'Title',
              border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
              suffixIcon: IconButton(
          icon: const Icon(Icons.clear),
          onPressed: _bookNameInput.clear,
        ),
            ),
          ),
          ),
          const Expanded(
            child: SizedBox.shrink(),)
        ],
        ),
          SizedBox(height: 8),
          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: 
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Text('Genre:',
            style: TextStyle(
              fontWeight: FontWeight.w200,
              fontSize: 16,
              )
            ),
            ),
          ),
          ),
          ConstrainedBox(
  constraints: const BoxConstraints(maxWidth: 275),
  child: TextField(
            controller: _bookGenreInput,
            readOnly: false,
            decoration: InputDecoration(
              hintText: 'Genre',
              border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
              suffixIcon: IconButton(
          icon: const Icon(Icons.clear),
          onPressed: _bookGenreInput.clear,
        ),
            ),
          ),
          ),
          const Expanded(
            child: SizedBox.shrink(),)
        ],
        ),
              SizedBox(height: 8),
         Row(
  children: [
    Expanded(
      child: Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Text(
            'Format:',
            style: TextStyle(
              fontWeight: FontWeight.w200,
              fontSize: 16,
            ),
          ),
        ),
      ),
    ),

    // 2. Center: Strictly centered on the screen
    ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 275),
      child: TextField(
        controller: _bookFormatInput,
        readOnly: false,
        decoration: InputDecoration(
          hintText: 'Format',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 4),
          suffixIcon: IconButton(
            icon: const Icon(Icons.clear),
            onPressed: _bookFormatInput.clear,
          ),
        ),
      ),
    ),
    const Expanded(
      child: SizedBox.shrink(),
    ),
  ],
)
      
              ]
                  ),
                );
      }
}