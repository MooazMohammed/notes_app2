import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app2/cubits/notes_cubit/cubit/notes_cubit.dart';
import 'package:notes_app2/models/note_model.dart';
import 'package:notes_app2/widgets/build_app_bar.dart';
import 'package:notes_app2/widgets/custom_text_field.dart';
import 'package:notes_app2/widgets/edit_color_list_view.dart';

class EditNoteViewBody extends StatefulWidget {
  const EditNoteViewBody({super.key, required this.note});
  final NoteModel note;

  @override
  State<EditNoteViewBody> createState() => _EditNoteViewBodyState();
}

class _EditNoteViewBodyState extends State<EditNoteViewBody> {
  String? title, subTitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          const SizedBox(height: 50),
          BuildAppBar(
            leadingText: 'Edit Notes',
            icon: Icon(Icons.check),
            onPressed: () {
              widget.note.title = title ?? widget.note.title;
              widget.note.subTitle = subTitle ?? widget.note.subTitle;
              widget.note.save();
              BlocProvider.of<NotesCubit>(context).fetchAllNotes();
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 40),
          Material(
            child: CustomTextField(
              hint: widget.note.title,
              maxlines: 1,
              onChanged: (p0) {
                title = p0;
              },
            ),
          ),
          // SizedBox(height: 10),
          Material(
            child: CustomTextField(
              hint: widget.note.subTitle,
              maxlines: 5,
              onChanged: (p0) {
                subTitle = p0;
              },
            ),
          ),

          EditColorListView(note: widget.note),
        ],
      ),
    );
  }
}
