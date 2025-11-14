import 'package:flutter/material.dart';
import 'database_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MusicApp());
}

class MusicApp extends StatelessWidget {
  const MusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MusicHomePage(),
    );
  }
}

class MusicHomePage extends StatefulWidget {
  @override
  State<MusicHomePage> createState() => _MusicHomePageState();
}

class _MusicHomePageState extends State<MusicHomePage> {
  final title = TextEditingController();
  final artist = TextEditingController();
  final album = TextEditingController();

  List<Song> songs = [];

  @override
  void initState() {
    super.initState();
    loadSongs();
  }

  Future<void> loadSongs() async {
    songs = await DatabaseHelper().getSongs();
    setState(() {});
  }

  Future<void> addSong() async {
    if (title.text.isEmpty || artist.text.isEmpty) return;

    await DatabaseHelper().insertSong(
      Song(title: title.text, artist: artist.text, album: album.text),
    );

    title.clear();
    artist.clear();
    album.clear();

    loadSongs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Music Library")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ---- Input Fields ----
            TextField(controller: title, decoration: const InputDecoration(labelText: "Title")),
            const SizedBox(height: 10),
            TextField(controller: artist, decoration: const InputDecoration(labelText: "Artist")),
            const SizedBox(height: 10),
            TextField(controller: album, decoration: const InputDecoration(labelText: "Album (Optional)")),
            const SizedBox(height: 15),
            ElevatedButton(onPressed: addSong, child: const Text("Add Song")),

            const SizedBox(height: 20),
            Text("Total Songs: ${songs.length}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),

            // ---- List of Songs ----
            Expanded(
              child: ListView.builder(
                itemCount: songs.length,
                itemBuilder: (_, i) {
                  final s = songs[i];
                  return ListTile(
                    leading: const Icon(Icons.music_note),
                    title: Text(s.title),
                    subtitle: Text("${s.artist} • ${s.album.isEmpty ? "Unknown" : s.album}"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
