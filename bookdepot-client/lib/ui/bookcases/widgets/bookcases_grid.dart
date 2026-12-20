import 'dart:ui';
import 'package:bookdepot_client/data/models/server_api_model.dart';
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
import 'package:bookdepot_client/data/models/deleted_filter.dart';

class BookcasesGrid extends StatelessWidget {
  BookcasesGrid({
    super.key,
    required this.bookcases,
  });

  final List<dynamic> bookcases;

 final TextEditingController _bookcaseTitleInput = TextEditingController();
   @override
  Widget build(BuildContext context) {
    final activeBookcases = getActiveItems(bookcases);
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
            itemCount: bookcases.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 375.0,
              crossAxisSpacing: 5.0,
              childAspectRatio: 0.7,// Set a fixed height for each grid item
              mainAxisSpacing: 5.0,
            ),
            itemBuilder: (context, index) {
              final bookcase = activeBookcases[index];
              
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
                onLongPressStart: (LongPressStartDetails details) {
                  showModalBottomSheet<void>(
                    context: context,
                    builder:  (BuildContext modalContext) {
                      return Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(modalContext).viewInsets.bottom),
                      child: Container(
                        height: 200,
                        color: Colors.amber,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              const Text('Update Bookcase'),
                              Column(
                                  mainAxisSize: .min,
                                  children: [              
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                      child: 
                                              Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: TextField(
                                              controller: _bookcaseTitleInput,
                                              decoration: const InputDecoration(
                                                hintText: 'Bookcase Title',
                                                border: OutlineInputBorder(),
                                                contentPadding: EdgeInsets.symmetric(horizontal: 16),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          IconButton.filled(
                                            icon: const Icon(Icons.add),
                                            onPressed: () async {
                                              final bookcaseName = _bookcaseTitleInput.text.trim();
                                              final api = ServerApiPost();
                                              final response1 = await api('/bookcase/update', {'id': bookcase['id'], 'case_name': bookcaseName});
                                              
                                              if (context.mounted) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(content: Text('Updated "$bookcaseName" - successfully!')),
                                              );
                                            if (!context.mounted) return;
                                            Navigator.pop(context, true);
                                              _bookcaseTitleInput.clear();
                                            }
                                            },
                                          ),
                                        ],

                                      ),
                                    ),
                                    ),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(backgroundColor:  Color.fromARGB(255, 255, 0, 0),),
                                      child: const Text('Delete Bookcase',
                                      selectionColor: Color.fromARGB(255, 255, 0, 0),),
                                      onPressed: () async {
                                              final api = ServerApiPost();
                                              final response1 = await api('/bookcase/delete', {'id': bookcase['id']});
                                              
                                              if (context.mounted) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(content: Text('Updated "$bookcase" - successfully!')),
                                              );
                                            if (!context.mounted) return;
                                            Navigator.pop(context, true);
                                              _bookcaseTitleInput.clear();
                                            }
                                            },
                                    ),
                                  ],
                                              ),
                                                ],
                                              ),
                                            ),
                      )
                                          );
                                        },
                                      );
                                      
                                    },
                                    child: Container(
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
                                            SizedBox(height: 8),
                      Chip(
                        backgroundColor: const Color.fromARGB(255, 239, 248, 249),
                        labelStyle: TextStyle(color: AppColors.childPageHeader),
                        label: Text(bookcase['case_name'] ?? 'Bookcase ${bookcase['sequence_ordinal'] ?? ''}', style: Theme.of(context).textTheme.labelLarge),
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