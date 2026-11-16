import 'package:flutter/material.dart';
import 'package:bookdepot_client/data/models/server_api_model.dart';

class ShelfAdd extends StatefulWidget {
  // Removed the unused 'bookcase' map parameter for cleaner embedding
  final String bookcaseId;

  // 2. Add it to the constructor as a required parameter
  const ShelfAdd({super.key, required this.bookcaseId});
  

  @override
  State<ShelfAdd> createState() => _ShelfAddState();
}

class _ShelfAddState extends State<ShelfAdd> {
  final TextEditingController _ShelfNameInput = TextEditingController();
  
  @override
  void dispose() {
    _ShelfNameInput.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    // Return a Column directly, omitting the Scaffold and AppBar
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Shelf'),
      ),
      body:Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Add a new shelf',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _ShelfNameInput,
                  decoration: const InputDecoration(
                    hintText: 'Enter shelf name...',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
              const SizedBox(width: 10, height: 10),
              IconButton.filled(
                icon: const Icon(Icons.add),
                onPressed: () async {
                  final api = ServerApiPost();
                  // ignore: unused_local_variable
                  final response1 = await api('/shelf/add', {'bookcase': widget.bookcaseId,
                  });
                  
                  if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added shelf successfully!')),
                  );
                  if (!mounted) return;
                    Navigator.pop(context, true);
                  }
                  if (!mounted) return;
Navigator.pop(context, true);
                },
              ),
            ],
          ),
        ),
      ],
      )
    );
  }
}