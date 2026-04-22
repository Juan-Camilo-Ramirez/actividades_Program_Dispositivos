// widgets/note_card.dart
import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  const NoteCard({required this.note, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      // ... (El mismo código del _NoteCard que ya tenías)
    );
  }
}