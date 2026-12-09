import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/authors/models/authors.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:bookdepot_client/ui/books/widgets/filtered_books_widget.dart';
=======
import 'package:bookdepot_client/ui/authors/widgets/author_books_widget.dart';
import 'package:bookdepot_client/data/models/themes.dart';

class AuthorLandingPage extends StatelessWidget {
  const AuthorLandingPage({super.key, required this.author, required this.authorId});
  final String? authorId;
>>>>>>> author landing page now shows books by author
  final Author author;

  @override
  Widget build(BuildContext context) {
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
              mainAxisSize: .max,
              children: [
                SizedBox(height: 8),
          Chip(
            backgroundColor: const Color.fromARGB(255, 192, 231, 233),
            labelStyle: TextStyle(color: AppColors.childPageHeader),
            label: Text('Books by ${author.name}', style: Theme.of(context).textTheme.labelLarge),
          ), 
          SizedBox(height: 8),
                Expanded(child: FilteredBooksGet(endpoint: '/books', authorId: authorId, author: author),)
>>>>>>> added authors get api calls to books widget and book landing
              ],
          )
    );
      }
<<<<<<< HEAD
}
=======
}
>>>>>>> author landing page added
