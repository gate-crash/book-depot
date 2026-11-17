import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/authors/widgets/author_landing.dart';
import 'package:bookdepot_client/ui/authors/models/authors.dart';
<<<<<<< HEAD
import 'package:bookdepot_client/data/models/themes.dart';
=======

>>>>>>> all grids moved to separate stateless widgets

class AuthorsGrid extends StatelessWidget {
  const AuthorsGrid({
    super.key,
    required this.authors, required this.sortedList,
  });
  
  final List<dynamic> authors;
  final List<dynamic> sortedList;
   @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {...PointerDeviceKind.values},
      ),
      child: GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        itemCount: sortedList.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 375.0,
          crossAxisSpacing: 5.0,
<<<<<<< HEAD
          childAspectRatio: 0.65,
=======
          childAspectRatio: 0.7,
>>>>>>> all grids moved to separate stateless widgets
          mainAxisSpacing: 5.0,
        ),
        itemBuilder: (context, index) {
          final author = sortedList[index];
          final authorId = author['id'];
          final name = author['first_name']?.toString() ?? '';
          final authorThumbnailPath =
              'https://covers.openlibrary.org/a/olid/$authorId-M.jpg';

<<<<<<< HEAD
          return ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                clipBehavior: Clip.antiAlias,
                child: GestureDetector(
=======
          return GestureDetector(
>>>>>>> all grids moved to separate stateless widgets
            behavior: HitTestBehavior.opaque,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => AuthorLandingPage(
                    author: Author.fromJson(author),
                    authorId: authorId,
                  ),
                ),
              );
            },
            child: Container(
<<<<<<< HEAD
              color: AppColors.gridBackground,
=======
              color: const Color.fromARGB(255, 235, 234, 214),
>>>>>>> all grids moved to separate stateless widgets
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CachedNetworkImage(
                    imageUrl: authorThumbnailPath,
<<<<<<< HEAD
<<<<<<< HEAD
                    fit: BoxFit.cover,
=======
                    fit: BoxFit.contain,
>>>>>>> all grids moved to separate stateless widgets
=======
                    fit: BoxFit.fill,
>>>>>>> fixing formatting and removing unused imports
                    width: double.infinity,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    errorWidget: (context, url, error) => Image.asset(
                      'assets/images/bookcase.png',
                      fit: BoxFit.fill,
                      width: double.infinity,
                    ),
                  ),
                  Padding(
<<<<<<< HEAD
<<<<<<< HEAD
                    padding: const EdgeInsets.all(12.0),
=======
                    padding: const EdgeInsets.all(8.0),
>>>>>>> all grids moved to separate stateless widgets
=======
                    padding: const EdgeInsets.all(12.0),
>>>>>>> fixing formatting and removing unused imports
                    child: Text(
                      name,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
<<<<<<< HEAD
                )
=======
>>>>>>> all grids moved to separate stateless widgets
          );
        },
      ),
    );
  }
}
