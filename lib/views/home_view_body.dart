import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app2/cubits/notes_cubit/cubit/notes_cubit.dart';
import 'package:notes_app2/views/notes_view.dart';
import 'package:notes_app2/widgets/build_app_bar.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  @override
  void initState() {
    BlocProvider.of<NotesCubit>(context).fetchAllNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          SizedBox(height: 50),
          BuildAppBar(leadingText: 'Notes', icon: Icon(Icons.search)),
          
          Expanded(child: NotesView()),
        ],
      ),
    );
  }
}
