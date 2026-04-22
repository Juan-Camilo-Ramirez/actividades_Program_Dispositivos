import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/note_service.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final NoteService _noteService = NoteService();
  
  // Inicializamos con listas vacías para evitar el error de "null"
  List<Note> allNotes = []; 
  List<Note> displayedNotes = []; 
  
  bool loading = true;
  String? error;
  final TextEditingController _searchController = TextEditingController();
  int _nextLocalId = 1000;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await _noteService.fetchNotes();
      setState(() {
        allNotes = result;
        displayedNotes = result;
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString().replaceAll('Exception: ', '');
        loading = false;
      });
    }
  }

  void _searchById(String query) {
    setState(() {
      if (query.isEmpty) {
        displayedNotes = List.from(allNotes);
      } else {
        displayedNotes = allNotes
            .where((note) => note.id.toString().contains(query))
            .toList();
      }
    });
  }

  void _showAddNoteDialog() {
    final titleController = TextEditingController();
    final bodyController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nueva Nota'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Título', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(labelText: 'Mensaje', border: OutlineInputBorder()),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.trim().isEmpty) return;
              
              final newNote = Note(
                id: _nextLocalId++, 
                title: titleController.text.trim(), 
                body: bodyController.text.trim()
              );

              setState(() {
                allNotes.insert(0, newNote);
                displayedNotes = List.from(allNotes);
                _searchController.clear();
              });

              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
            child: const Text('Guardar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text('Mis Notas', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              controller: _searchController,
              keyboardType: TextInputType.number,
              onChanged: _searchById,
              decoration: InputDecoration(
                hintText: 'Buscar por ID...',
                prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              ),
            ),
          ),
        ),
      ),
      body: loading 
        ? const Center(child: CircularProgressIndicator(color: Colors.blueAccent))
        : error != null
          ? Center(child: Text(error!, style: const TextStyle(color: Colors.red)))
          : displayedNotes.isEmpty
            ? const Center(child: Text('No hay notas disponibles.'))
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: displayedNotes.length,
                itemBuilder: (context, index) {
                  final note = displayedNotes[index];
                  return Card(
                    key: ValueKey(note.id), // Ayuda a Flutter a trackear los items
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue.shade50,
                        child: Text('${note.id}', style: const TextStyle(fontSize: 10, color: Colors.blue)),
                      ),
                      title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(note.body),
                    ),
                  );
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddNoteDialog,
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}