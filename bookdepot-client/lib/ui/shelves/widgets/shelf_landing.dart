import 'package:bookdepot_client/ui/books/widgets/books_widget.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/data/models/themes.dart';
import 'package:bookdepot_client/ui/shelves/models/shelf.dart';


class ShelfLandingPage extends StatelessWidget {
  const ShelfLandingPage({super.key, required this.shelf});

  final Shelf shelf;

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    String title;
    if (shelf.caseName != null && shelf.caseName!.isNotEmpty) {
      title = shelf.id!;
    } else {
      title = 'Shelf ${shelf.id ?? ''}';
    }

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
<<<<<<< HEAD
        backgroundColor: AppColors.navigationBar,
        foregroundColor: AppColors.childPageHeader,
      ),
      // 3. Place the TabBarView in the body of the Scaffold
      body: Center(
        child: BooksGet(endpoint: '/shelf/get-books', payload: {"shelf": shelf.id}),
        
=======
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
        backgroundColor: const Color.fromARGB(255, 84, 47, 126),
        foregroundColor: Colors.white,
      ),
      // 3. Place the TabBarView in the body of the Scaffold
      body: Center(
<<<<<<< HEAD
<<<<<<< HEAD
        child: BooksGet(shelfId: shelf.id!),
<<<<<<< HEAD
  return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Expanded(
            child: BooksGet(shelfId: shelf.id!),
          ),
        ],
=======
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
=======
        child: AllBooksGet(endpoint: '/shelf/get-books', payload: {"shelf": shelf.id}),
=======
        child: BooksGet(endpoint: '/shelf/get-books', payload: {"shelf": shelf.id}),
>>>>>>> updated booksget
        
>>>>>>> added book cover functionality. refactored books and all books widget into one
      ),
    );
  }
}
