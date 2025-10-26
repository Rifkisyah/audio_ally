import 'dart:convert';
import 'package:http/http.dart' as http;

import 'dart:convert';

class MusicBrainzService {
  static const String _baseUrl = 'https://musicbrainz.org/ws/2/recording';

  Future<List<dynamic>> fetchSongsByArtist(String artist) async {
    final uri = Uri.parse('$_baseUrl?query=artist:"$artist"&fmt=json');

    final response = await http.get(uri, headers: {
      'User-Agent': 'AudioAlly/1.0 (rerolabadi@gmail.com)'
    });

    if (response.statusCode == 200){
      final data = json.decode(response.body);
      return data['recordings'] ?? [];
    } else {
      throw Exception('Songs Not Avaible');
    }
  }
}