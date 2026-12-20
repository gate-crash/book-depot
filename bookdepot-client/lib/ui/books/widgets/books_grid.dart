import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/books/widgets/book_landing.dart';
import 'package:bookdepot_client/ui/books/models/book.dart';
import 'package:bookdepot_client/ui/authors/models/authors.dart';
import 'package:bookdepot_client/data/models/themes.dart';
import 'package:bookdepot_client/ui/books/widgets/book_update.dart';

class BooksGrid extends StatelessWidget {
  const BooksGrid({
    super.key,
    required this.books,
    required this.authors,
  });

  final List<dynamic> books;
  final List<dynamic> authors;
   @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return const Center(child: Text('No books available'));
    }
<<<<<<< HEAD
<<<<<<< HEAD
=======
    final authorsById = {
      for (final author in authors) author['id']: author,
    };
>>>>>>> refactoring
=======
>>>>>>> refactoring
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
              return ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                clipBehavior: Clip.antiAlias,
                child: GestureDetector(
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
                onLongPressStart: (LongPressStartDetails details) {
                  showModalBottomSheet<void>(
                    context: context,
                    builder: (BuildContext context) {
                      return Container(
                        height: 200,
                        color: Colors.amber,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              const Text('Update Book'),
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: ElevatedButton(
                                      child: const Text('Edit Book'),
                                      onPressed: () => Navigator.push(
                                        context,
                                        MaterialPageRoute<void>(
                                          builder: (context) => BookUpdatePage(
                                            book: Book.fromJson(book),
                                            author: Author.fromJson(author),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: ElevatedButton(
                                      child: const Text('Move Book'),
                                      onPressed: () => Navigator.push(
                                        context,
                                        MaterialPageRoute<void>(
                                          builder: (context) => BookUpdatePage(
                                            book: Book.fromJson(book),
                                            author: Author.fromJson(author),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: ElevatedButton(
                                      child: const Text('Delete Book'),
                                      onPressed: () => Navigator.push(
                                        context,
                                        MaterialPageRoute<void>(
                                          builder: (context) => BookUpdatePage(
                                            book: Book.fromJson(book),
                                            author: Author.fromJson(author),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Container(
                  color: AppColors.gridBackground,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 8),
                      Expanded(
                        child: CachedNetworkImage(
                                  imageUrl: book['thumbnail_filename'] ?? '',
                                  fit: BoxFit.contain,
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
                      ),
                      SizedBox(height: 4),
<<<<<<< HEAD
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),                      
                        child: Text(book['title'],
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(height: 2),                      
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),                      
=======
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),                      
                        child: Text(book['title'],
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(height: 2),                      
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),                      
>>>>>>> 55d11a69c76c2f9591bc7b69528ad4b26be061e2
                        child: Text(
                          author['name'] ?? 'No Author',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(height: 8),
                    ],
                  ),
                )
                )
<<<<<<< HEAD
                )
=======
>>>>>>> refactoring
                              );
            },
          ),
        );
  }
}