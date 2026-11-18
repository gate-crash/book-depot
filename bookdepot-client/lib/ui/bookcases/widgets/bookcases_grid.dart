import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/bookcases/widgets/bookcase_landing.dart';
import 'package:bookdepot_client/ui/bookcases/models/bookcase.dart';
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:bookdepot_client/data/models/themes.dart';
=======

>>>>>>> all grids moved to separate stateless widgets
=======
import 'package:bookdepot_client/data/models/themes.dart';
>>>>>>> adding themes

class BookcasesGrid extends StatelessWidget {
  const BookcasesGrid({
    super.key,
    required this.bookcases,
  });

  final List<dynamic> bookcases;
   @override
  Widget build(BuildContext context) {
    if (bookcases.isEmpty) {
      return const Center(child: Text('No bookcases available'));
    }
<<<<<<< HEAD
<<<<<<< HEAD
        return Padding(
          padding: EdgeInsetsGeometry.directional(
            top: 8.0,
            bottom: 8.0),
          child: ScrollConfiguration(
=======
        return ScrollConfiguration(
>>>>>>> all grids moved to separate stateless widgets
=======
        return Padding(
          padding: EdgeInsetsGeometry.directional(
            top: 8.0,
            bottom: 8.0),
          child: ScrollConfiguration(
>>>>>>> added clip r rect to grids.
          behavior: const MaterialScrollBehavior().copyWith(
            dragDevices: {...PointerDeviceKind.values},
          ),
          child: GridView.builder(
<<<<<<< HEAD
<<<<<<< HEAD
            padding: const EdgeInsets.symmetric(horizontal: 8.0), 
=======
            padding: const EdgeInsets.symmetric(horizontal: 10.0), 
>>>>>>> all grids moved to separate stateless widgets
=======
            padding: const EdgeInsets.symmetric(horizontal: 8.0), 
>>>>>>> fixed display issue with bookcasesgrid
            itemCount: bookcases.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 375.0,
              crossAxisSpacing: 5.0,
              childAspectRatio: 0.7,// Set a fixed height for each grid item
              mainAxisSpacing: 5.0,
            ),
            itemBuilder: (context, index) {
              final bookcase = bookcases[index];
              
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> added clip r rect to grids.
              return ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                clipBehavior: Clip.antiAlias,
                child: GestureDetector(
<<<<<<< HEAD
=======
              return GestureDetector(
>>>>>>> all grids moved to separate stateless widgets
=======
>>>>>>> added clip r rect to grids.
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => BookcaseLandingPage(
                        bookcase: BookCase.fromJson(bookcase),
                      ),
                    ),
                  );
                },
                child: Container(
<<<<<<< HEAD
<<<<<<< HEAD
                  color: AppColors.gridBackground,
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(
                          child: Image.asset(
                            'assets/images/bookcase.png',
                            fit: BoxFit.fill,
                          ),
                        ),
                        Text(
                            bookcase['case_name'] ??
                                'Bookcase ${bookcase['sequence_ordinal'] ?? ''}',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  )
                )
              );
            },
          )
        )
      );
    }
  }
=======
                  color: const Color.fromARGB(255, 235, 234, 214),
=======
                  color: AppColors.gridBackground,
<<<<<<< HEAD
>>>>>>> adding themes
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Image.asset(
                          'assets/images/bookcase.png',
                          fit: BoxFit.fill,
=======
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(
                          child: Image.asset(
                            'assets/images/bookcase.png',
                            fit: BoxFit.fill,
                          ),
>>>>>>> added clip r rect to grids.
                        ),
                        Text(
                            bookcase['case_name'] ??
                                'Bookcase ${bookcase['sequence_ordinal'] ?? ''}',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  )
                )
              );
            },
          )
<<<<<<< HEAD
        ); }
}
>>>>>>> all grids moved to separate stateless widgets
=======
        )
      );
    }
  }
>>>>>>> added clip r rect to grids.
