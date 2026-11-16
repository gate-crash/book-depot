import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/authors/models/authors.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:bookdepot_client/ui/books/widgets/filtered_books_widget.dart';
=======
import 'package:bookdepot_client/ui/authors/widgets/author_books_widget.dart';
>>>>>>> added book cover functionality. refactored books and all books widget into one

class AuthorLandingPage extends StatelessWidget {
  const AuthorLandingPage({super.key, required this.author, required this.authorId});
  final String? authorId;
=======


class AuthorLandingPage extends StatelessWidget {
  const AuthorLandingPage({super.key, required this.author});

>>>>>>> author landing page added
=======
import 'package:bookdepot_client/ui/books/widgets/filtered_books_widget.dart';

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
<<<<<<< HEAD
            backgroundColor: AppColors.navigationBar,
            foregroundColor: AppColors.childPageHeader,
          ),
          // 3. Place the TabBarView in the body of the Scaffold
          body: Column(
              mainAxisSize: .max,
              children: [
                ListTile(
                  leading: Icon(Icons.person_3_outlined),
                  title: Text(author.name!,),
                  subtitle: Text(authorId!),
                ),
                Expanded(child: FilteredBooksGet(endpoint: '/books', authorId: authorId, author: author),)
                  title: Text(author.firstName!,),
                  subtitle: Text(authorId!),
                ),
=======
            backgroundColor: const Color.fromARGB(255, 84, 47, 126),
            foregroundColor: Colors.white,
          ),
          // 3. Place the TabBarView in the body of the Scaffold
          body: Column(
              mainAxisSize: .max,
              children: [
                ListTile(
                  leading: Icon(Icons.person_3_outlined),
                  title: Text(author.name!,),
                  subtitle: Text(authorId!),
                ),
<<<<<<< HEAD
<<<<<<< HEAD
                )
>>>>>>> author landing page added
=======
                Expanded(child: FilteredBooksGet(endpoint: '/books', authorId: authorId,),)
>>>>>>> author landing page now shows books by author
=======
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
