import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/books/models/book.dart';
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:bookdepot_client/ui/authors/models/authors.dart';
import 'package:bookdepot_client/ui/authors/widgets/author_landing.dart';
import 'package:bookdepot_client/data/models/themes.dart';

class BookLandingPage extends StatelessWidget {
  const BookLandingPage({super.key, required this.book, required this.author});
=======
import 'package:bookdepot_client/data/models/server_api_model.dart';
=======
>>>>>>> refactoring
import 'package:bookdepot_client/ui/authors/models/authors.dart';

class BookLandingPage extends StatelessWidget {
<<<<<<< HEAD
  const BookLandingPage({super.key, required this.book});
>>>>>>> updated booksget
=======
  const BookLandingPage({super.key, required this.book, required this.author});
>>>>>>> added authors get api calls to books widget and book landing
  
  final Book book;
  final Author author;
 

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final authorName = author.name as String;
<<<<<<< HEAD
=======
>>>>>>> major functionality added for book add. refactoring needed
=======
    
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
    final authorName = author.name as String;
>>>>>>> added authors get api calls to books widget and book landing
    final thumbnailPath = book.thumbnailFilename != null && book.thumbnailFilename!.isNotEmpty
        ? '${book.thumbnailFilename}'
        : 'assets/images/bookcase.png';
=======
>>>>>>> refactoring
    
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
<<<<<<< HEAD
<<<<<<< HEAD
              );
          },
          child: Text(authorName),
=======
                Flexible(
<<<<<<< HEAD
                child: Image.asset('assets/images/bookcase.png',
                fit: BoxFit.contain,
>>>>>>> updating placeholder images
                ),
=======
                Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          authorName,
                        ),
>>>>>>> added authors get api calls to books widget and book landing
                      ),
                Flexible(
                child: CachedNetworkImage(
                                  imageUrl: book.thumbnailFilename ?? '',
<<<<<<< HEAD
<<<<<<< HEAD
                                  fit: BoxFit.contain,
                                  width: 250,
=======
                                  fit: BoxFit.fill,
                                  width: double.infinity,
>>>>>>> added book cover functionality. refactored books and all books widget into one
=======
                                  fit: BoxFit.contain,
                                  width: 250,
>>>>>>> updated booksget
                                  placeholder: (context, url) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Image.asset(
                                    'assets/images/bookcase.png',
<<<<<<< HEAD
<<<<<<< HEAD
                                    fit: BoxFit.contain,
                                  ),
                                )
=======
                child: Image.asset(
                          thumbnailPath,
                          fit: BoxFit.fill,
                        ),
>>>>>>> major functionality added for book add. refactoring needed
=======
                                    fit: BoxFit.fill,
                                    width: double.infinity,
=======
                                    fit: BoxFit.contain,
>>>>>>> updated booksget
                                  ),
                                )
>>>>>>> added book cover functionality. refactored books and all books widget into one
                )
                
              ],
          )
    );
      }
}
