import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/bookcases/widgets/bookcases_widget.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:bookdepot_client/ui/books/widgets/books_widget.dart';
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
=======
>>>>>>> removing unused imports
import 'package:bookdepot_client/ui/books/widgets/all_books_widget.dart';
=======
import 'package:bookdepot_client/ui/books/widgets/books_widget.dart';
>>>>>>> added book cover functionality. refactored books and all books widget into one
import 'package:bookdepot_client/ui/authors/widgets/authors_widget.dart';
import 'package:bookdepot_client/api/bookcases_get.dart';
import 'package:bookdepot_client/dataModels/bookcase_widget.dart';
import 'package:bookdepot_client/dataModels/bookcase_add_widget.dart';
import 'package:bookdepot_client/dataModels/bookcases_widget.dart';

void main() {
  runApp(const MaterialApp(title: 'Book Depot', home: BookDepot()));
}

class BookDepot extends StatelessWidget {
  const BookDepot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Book Depot'),
            centerTitle: true,
            backgroundColor: AppColors.navigationBar,
            foregroundColor: const Color.fromARGB(255, 0, 0, 0),
          ),
          // 3. Place the TabBarView in the body of the Scaffold
          body: TabBarView(
            children: [
              Center(child: BookcasesGet(),),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              Center(child: BooksGet(
=======
>>>>>>> fixed all books flow
              Center(child: AllBooksGet(
=======
              Center(child: BooksGet(
>>>>>>> updated booksget
                  endpoint: '/books', 
                  payload: {},
                ),),
<<<<<<< HEAD
=======
              Center(child: AllBooksGet(),),
>>>>>>> fixed get books functionality. separated get books by shelf from get all books
=======
>>>>>>> fixed all books flow
              Center(child: AuthorsGet()),
            ],
    const title = 'Bookcases';

    return Scaffold(
      appBar: AppBar(title: const Text(title)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Your existing horizontal list
          Container(
            margin: const EdgeInsets.symmetric(vertical: 20),
            height: 400,
            child: BookcasesGet(),
          ),
          bottomNavigationBar: const Material(
              color:  AppColors.navigationBar,
              child: SafeArea(
                bottom: true,
                child: TabBar(
              labelColor: Color.fromARGB(255, 40, 33, 41),
              unselectedLabelColor: Color.fromARGB(255, 42, 31, 43),
              indicatorColor: Color.fromARGB(255, 60, 46, 61),
              dividerColor: Colors.transparent,
              tabs: [
                Tab(icon: Icon(Icons.shelves), text: 'Bookcases'),
                Tab(icon: Icon(Icons.book), text: 'Books'),
                Tab(icon: Icon(Icons.book), text: 'Authors'),
              ],
            ),
             )  
        ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: BookcaseAdd(),
            backgroundColor: const Color.fromARGB(255, 16, 99, 30),
            foregroundColor: Colors.white,
            bottom: const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.white,
              tabs: [
                Tab(icon: Icon(Icons.book), text: 'Bookcases'),
                Tab(icon: Icon(Icons.add_box_outlined), text: 'Add Bookcase'),
              ],
            ),
          ),
          // 3. Place the TabBarView in the body of the Scaffold
          body: const TabBarView(
            children: [
              Center(child: BookcasesGet(),),
              Center(child: BookcaseAdd(),),
            ],
          ),
        ),
      ),
      )
    );
  }
}
