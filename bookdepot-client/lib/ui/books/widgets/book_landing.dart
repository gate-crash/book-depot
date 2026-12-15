import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/books/models/book.dart';
import 'package:bookdepot_client/ui/books/widgets/book_update.dart';
import 'package:bookdepot_client/ui/authors/models/authors.dart';
import 'package:bookdepot_client/ui/authors/widgets/author_landing.dart';
import 'package:bookdepot_client/data/models/themes.dart';

class BookLandingPage extends StatefulWidget {
  const BookLandingPage({super.key, required this.book, required this.author});
  final Book book;
  final Author author;

 
  @override
  State<BookLandingPage> createState() => _BookLandingState();
}
class _BookLandingState extends State<BookLandingPage> {
  @override
  Widget build(BuildContext context) {
    final authorName = widget.author.name as String;  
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
                  title: Text(widget.book.title!,),
                  subtitle: GestureDetector(
          onTap: () {
            // Pops all screens off the stack until it reaches the root screen
            Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => AuthorLandingPage(
                    author: widget.author,
                    authorId: widget.author.id,
                  ),
                ),
              );
          },
          child: Text(authorName),
                ),
                      ),
                Flexible(
                child: CachedNetworkImage(
                                  imageUrl: widget.book.thumbnailFilename ?? '',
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
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => BookUpdatePage(
                    author: widget.author,
                    book: widget.book,
                  ),
                ),
              );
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
  constraints: const BoxConstraints(maxWidth: 375),
  child: TextField(
            controller: TextEditingController(text: widget.book.title),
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
  constraints: const BoxConstraints(maxWidth: 375),
  child: TextField(
            controller: TextEditingController(text: widget.book.genre),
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
  constraints: const BoxConstraints(maxWidth: 375),
  child: TextField(
            controller: TextEditingController(text: widget.book.format),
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
          )
    );
      }
}