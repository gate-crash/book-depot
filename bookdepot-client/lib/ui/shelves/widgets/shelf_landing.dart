import 'package:bookdepot_client/ui/books/widgets/books_widget.dart';
import 'package:bookdepot_client/ui/shelves/models/shelf.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/data/models/themes.dart';
import 'package:bookdepot_client/ui/shelves/models/shelf.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/data/models/themes.dart';
import 'package:bookdepot_client/data/widgets/appbar.dart';

class ShelfLandingPage extends StatelessWidget {
  const ShelfLandingPage({super.key, required this.shelf});

  final Shelf shelf;

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    String title;
    if (shelf.shelfName != null && shelf.shelfName!.isNotEmpty) {
      title = shelf.shelfName!;
    } else {
      title = 'Shelf ${shelf.id ?? ''}';
    }

    return Scaffold(
      appBar: BookDepotAppBar(),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 8),
          Chip(
            backgroundColor: const Color.fromARGB(255, 192, 231, 233),
            labelStyle: TextStyle(color: AppColors.childPageHeader),
            label: Text('Books on Shelf - ${shelf.shelfName}', style: Theme.of(context).textTheme.labelLarge),
          ),
          SizedBox(height: 8),
          Expanded(
        child: BooksGet(endpoint: '/shelf/get-books', payload: {"shelf": shelf.id}),
        
      ),
    );
  }
}
