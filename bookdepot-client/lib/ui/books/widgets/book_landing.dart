import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/books/models/book.dart';
import 'package:bookdepot_client/ui/books/widgets/book_update.dart';
import 'package:bookdepot_client/ui/authors/models/authors.dart';
import 'package:bookdepot_client/ui/authors/widgets/author_landing.dart';
import 'package:bookdepot_client/data/models/themes.dart';
import 'package:bookdepot_client/data/widgets/appbar.dart';
import 'package:bookdepot_client/data/models/server_api_model.dart';

class BookLandingPage extends StatefulWidget {
  const BookLandingPage({super.key, required this.bookId, required this.author});
  
  final Author author;
  final String bookId;
    @override
  State<BookLandingPage> createState() {
    return _BookLandingState();
  }
}

 
class _BookLandingState extends State<BookLandingPage> {
  // Store the future in a state variable so it doesn't refetch on every rebuild
  late Future<Map<String, dynamic>> _dataFuture;

  final ServerApiGet _serverApiService = ServerApiGet();
  
  @override
  void initState() {
    super.initState();
    final bookGetCall = _serverApiService.serverDataGet('/book', {'id': widget.bookId});
    _dataFuture = bookGetCall;
  }

  @override
  Widget build(BuildContext context) {
    final authorName = widget.author.name as String; 
    return Scaffold(
          appBar: BookDepotAppBar(),
          body: FutureBuilder<Map<String, dynamic>>(
  future: _dataFuture,
  builder: (context, snapshot) {
    if (snapshot.hasError) {
      return Center(child: Text('Error loading book: ${snapshot.error}'));
    }

    if (snapshot.connectionState == ConnectionState.waiting || !snapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }

    final data = snapshot.data!;
    final Book book = Book.fromJson(data);
    final title = (data['title'] as String?) ?? book.title ?? '';
    final genre = (data['genre'] as String?) ?? book.genre ?? '';
    final format = (data['format'] as String?) ?? book.format ?? '';
    final thumbnail = (data['thumbnail_filename'] as String?) ??
        book.thumbnailFilename ??
        '';
    return Column(
      mainAxisSize: .min,
      children: [
        // Swap widget.book.title!, widget.book.genre, etc. for title, genre, format, thumbnail
        // (Optional) show a subtle loading bar while refetching:
        if (snapshot.connectionState == ConnectionState.waiting)
          const LinearProgressIndicator(),
        ListTile(
          leading: const Icon(Icons.book),
          title: Text(title),
          subtitle: GestureDetector(
            onTap: () { /* ... */ },
            child: Text(authorName),
                ),
                      ),
                Flexible(
                child: CachedNetworkImage(
                                  imageUrl: thumbnail,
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
          label: const Text('Edit Book Details'),
          icon: const Icon(Icons.edit),
          onPressed: () async {
            await Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => BookUpdatePage(
                    author: widget.author,
                    book: book,
                  ),
                ),
                
              );
                          setState(() {
      _dataFuture = _serverApiService.serverDataGet('/book', {'id': book.id});
    });
              
          },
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
            controller: TextEditingController(text: title),
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Title',
              border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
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
            controller: TextEditingController(text: genre),
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Genre',
              border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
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
                child: Text('Format:',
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
            controller: TextEditingController(text: format),
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Format',
              border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
            ),
          ),
          ),
          const Expanded(
            child: SizedBox.shrink(),)
        ],
        ),
              ],
            );
          },
            ),
            );
          }
        }