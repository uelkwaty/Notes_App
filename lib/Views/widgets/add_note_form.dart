import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:note_app/Model/Note_model.dart';
import 'package:note_app/Views/widgets/Colors_List_view.dart';
import 'package:note_app/Views/widgets/coustom_text_field.dart';
import 'package:note_app/Views/widgets/custom_buttom.dart';
import 'package:note_app/cubits/add_note_cubit/cubit/read_notes_cubit_cubit.dart';
import 'package:note_app/cubits/add_note_cubit/notes_cubit.dart';

class AddNoteForm extends StatefulWidget {
  const AddNoteForm({super.key});
  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}

class _AddNoteFormState extends State<AddNoteForm> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  String? title, subTitle;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      autovalidateMode: autoValidateMode,
      child: Column(
        children: [
          const SizedBox(height: 32),
          CustomTextField(hint: 'Title', onSaved: (value) => title = value),
          const SizedBox(height: 16),
          CustomTextField(
            hint: 'Content',
            maxLines: 5,
            onSaved: (value) => subTitle = value,
          ),
          const SizedBox(height: 16),
          const ColorsListView(),
          const SizedBox(height: 16),

          BlocBuilder<NotesCubit, NotesState>(
            builder: (context, state) {
              return CustomBottom(
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    var currentDate = DateTime.now();
                    var formattedCurrentDate = DateFormat.yMEd().format(
                      currentDate,
                    );
                    var noteModel = NoteModel(
                      title: title!,
                      subTitle: subTitle!,
                      date: formattedCurrentDate,
                      color: Colors.orange.toARGB32(),
                    );
                    await BlocProvider.of<NotesCubit>(context)
                        .addNote(noteModel);
                    BlocProvider.of<ReadNotesCubit>(context).fetchAllNotes();
                    Navigator.pop(context, {
                      'title': title,
                      'subTitle': subTitle,
                    });
                  } else {
                    autoValidateMode = AutovalidateMode.always;
                    setState(() {});
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
