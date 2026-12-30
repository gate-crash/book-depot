import 'package:flutter/material.dart';
import 'package:bookdepot_client/data/models/themes.dart';

class BookDepotAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const BookDepotAppBar(
    {
  super.key,
  this.title = 'Book Dept',
    });
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  void _navigateHome(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }
  @override Widget build(BuildContext context) {
    return AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Back',
              onPressed: () {
                Navigator.pop(context); // Navigate back to the previous screen
              },
            ),
            title: GestureDetector(
              onTap: () {
                // Pops all screens off the stack until it reaches the root screen
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Book Depot')
              ,
              ),
            
            centerTitle: true,
            backgroundColor: AppColors.navigationBar,
            foregroundColor: AppColors.childPageHeader,
            actions: [
      IconButton(
        icon: const Icon(Icons.home),
        tooltip: 'Home',
        onPressed: () {Navigator.popUntil(context, (route) => route.isFirst);
        },
      ),
    ],
    );
  }
  }