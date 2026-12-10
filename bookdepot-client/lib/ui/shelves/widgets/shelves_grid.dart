import 'dart:ui';
import 'package:bookdepot_client/data/models/server_api_model.dart';
import 'package:flutter/material.dart';
import 'package:bookdepot_client/ui/shelves/widgets/shelf_landing.dart';
import 'package:bookdepot_client/ui/shelves/models/shelf.dart';
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:bookdepot_client/data/models/themes.dart';
<<<<<<< HEAD
=======
>>>>>>> all grids moved to separate stateless widgets
=======
import 'package:bookdepot_client/data/models/themes.dart';
>>>>>>> adding themes
=======
import 'package:bookdepot_client/data/models/deleted_filter.dart';
>>>>>>> added shelf update/delete functionality. added a deleted filter function


class ShelvesGrid extends StatelessWidget {
  ShelvesGrid({
    super.key,
    required this.shelves,
  });

  final List<dynamic> shelves;
  final TextEditingController _shelfTitleInput = TextEditingController();
   @override
  Widget build(BuildContext context) {
    final activeShelves = getActiveItems(shelves);
    if (shelves.isEmpty) {
      return const Center(child: Text('No Shelves on this bookcase'));
    }
        return ScrollConfiguration(
          behavior: const MaterialScrollBehavior().copyWith(
            dragDevices: {...PointerDeviceKind.values},
          ),
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10.0), 
            itemCount: activeShelves.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 375.0,
              crossAxisSpacing: 5.0,
              childAspectRatio: 0.7,// Set a fixed height for each grid item
              mainAxisSpacing: 5.0,
            ),
            itemBuilder: (context, index) {
              final shelf = activeShelves[index];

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
                      builder: (context) => ShelfLandingPage(
                        shelf: Shelf.fromJson(shelf),
                      ),
                    ),
                  );
                },
                onLongPressStart: (LongPressStartDetails details) {
                  showModalBottomSheet<void>(
                    
                    context: context,
                    builder: (BuildContext modalContext) {
                      return Padding(padding: EdgeInsets.only(bottom: MediaQuery.of(modalContext).viewInsets.bottom),
                      child: Container(
                        height: 200,
                        color: Colors.amber,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              const Text('Update Shelf'),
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
                                              controller: _shelfTitleInput,
                                              decoration: const InputDecoration(
                                                hintText: 'Shelf Title',
                                                border: OutlineInputBorder(),
                                                contentPadding: EdgeInsets.symmetric(horizontal: 16),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          IconButton.filled(
                                            icon: const Icon(Icons.arrow_forward),
                                            onPressed: () async {
                                              final shelfName = _shelfTitleInput.text.trim();
                                              final api = ServerApiPost();
                                              final response1 = await api('/shelf/update', {'id': shelf['id'], 'shelf_name': shelfName});
                                              
                                              if (context.mounted) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(content: Text('Updated "$shelfName" - successfully!')),
                                              );
                                            if (!context.mounted) return;
                                            Navigator.pop(context, true);
                                              _shelfTitleInput.clear();
                                            }
                                            },
                                          ),
                                        ],

                                      ),
                                    ),
                                    ),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(backgroundColor:  Color.fromARGB(255, 230, 49, 49),
                                                                      foregroundColor: const Color.fromARGB(255, 0, 0, 0)),
                                      child: const Text('Delete Shelf',
                                      selectionColor: Color.fromARGB(255, 255, 0, 0),),
                                      onPressed: () async {
                                              final api = ServerApiPost();
                                              final response1 = await api('/shelf/delete', {'id': shelf['id']});
                                              
                                              if (context.mounted) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(content: Text('Updated Shelf successfully!')),
                                              );
                                            if (!context.mounted) return;
                                            Navigator.pop(context, true);
                                              _shelfTitleInput.clear();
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
<<<<<<< HEAD
<<<<<<< HEAD
                  color: AppColors.gridBackground,
=======
                  color: const Color.fromARGB(255, 235, 234, 214),
>>>>>>> all grids moved to separate stateless widgets
=======
                  color: AppColors.gridBackground,
>>>>>>> adding themes
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Icon(
                          Icons.collections_bookmark,
                          size: 200,
                          color: const Color.fromARGB(255, 74, 243, 102),
                        )
                      ),
                      SizedBox(height: 8),
                      Chip(
                        backgroundColor: const Color.fromARGB(255, 239, 248, 249),
                        labelStyle: TextStyle(color: AppColors.childPageHeader),
                        label: Text(shelf['shelf_name'] ?? 'Shelf ${shelf['sequence_ordinal'] ?? ''}', style: Theme.of(context).textTheme.labelLarge),
                      ),
                    ],
                  ),
                )
<<<<<<< HEAD
<<<<<<< HEAD
                )
=======
>>>>>>> all grids moved to separate stateless widgets
=======
                )
>>>>>>> added clip r rect to grids.
                              );
            },
          )
        );

  }
}