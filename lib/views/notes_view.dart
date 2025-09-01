import 'package:flutter/material.dart';
import 'package:notes_app2/widgets/custom_notes_list.dart';
import 'package:notes_app2/widgets/model_bottom_sheet.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: Colors.cyan,
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            context: context,
            builder: (context) {
              return const ModelBottomSheet();
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    
      body: const NotesList(),
    );
  }
}
