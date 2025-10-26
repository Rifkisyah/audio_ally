import 'package:flutter/material.dart';
import '../services/musicbrainz_service.dart';

class MusicListPage extends StatefulWidget {
  const MusicListPage({super.key});

  @override
  State<MusicListPage> createState() => _MusicListPageState();
}

class _MusicListPageState extends State<MusicListPage> {
  final _service = MusicBrainzService();
  List<dynamic> _songs = [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadSongs();
  }

  Future<void> _loadSongs() async {
    setState(() => _loading = true);

    try {
      final songs = await _service.fetchSongsByArtist('Coldplay');
      setState(() => _songs = songs);
    } catch (e) {
      print(e);
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AudioAlly', style: TextStyle(color: Colors.white, fontSize: 24,),),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      backgroundColor: Colors.black,
      body: RefreshIndicator(
        onRefresh: _loadSongs,
        color: Colors.green,
        child: _loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(
          itemCount: _songs.length,
          itemBuilder: (context, index) {
            final song = _songs[index];
            final title = song['title'] ?? 'Unknown title';
            final artistName = song['artist-credit']?[0]?['name'] ?? 'Unknown artist';
            final album = song['releases']?[0]?['title'] ?? 'Unknown album';
            return Card(
              margin: EdgeInsets.all(16),
              elevation: 2.0,
              color: Colors.black,
              child: ListTile(
                leading: Icon(Icons.play_arrow, color: Colors.white,),
                title: Text(title),
                subtitle: Text('$artistName • $album'),
                tileColor: Colors.green,
                textColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(60)),
              ),
            );
          },
        ),
      ),
    );
  }
}
