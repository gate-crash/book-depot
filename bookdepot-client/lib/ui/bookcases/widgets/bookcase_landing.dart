import 'package:bookdepot_client/ui/shelves/widgets/shelves_widget.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/bookcases/models/bookcase.dart';
import 'package:bookdepot_client/data/models/themes.dart';
import 'package:bookdepot_client/data/widgets/appbar.dart';

class BookcaseLandingPage extends StatelessWidget {
  const BookcaseLandingPage({super.key, required this.bookcase});

  final BookCase bookcase;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BookDepotAppBar(),
      body:
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
        SizedBox(height: 8),
          Chip(
            backgroundColor: const Color.fromARGB(255, 192, 231, 233),
            labelStyle: TextStyle(color: AppColors.childPageHeader),
            label: Text('Shelves on Bookcase - ${bookcase.caseName}', style: Theme.of(context).textTheme.labelLarge),
          ), 
      Expanded(
        child: ShelvesGet(bookcaseId: bookcase.id!),
      ),
        ]
      ),
    );
  }
}