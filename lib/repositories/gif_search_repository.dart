import 'dart:convert';
import 'package:http/http.dart' as http;

class GifSearchRepository {
  String? search;
  int offset = 0;

  Future<Map> getGifs() async {
    String urlString;

    if (search == null) {
      urlString =
          "https://api.giphy.com/v1/gifs/trending?api_key=XiGB49WXFS7tEKq0IVUhYtYPGA3yC2ak&limit=25&offset=0&rating=g&bundle=messaging_non_clips";
    } else {
      urlString =
          "https://api.giphy.com/v1/gifs/search?api_key=XiGB49WXFS7tEKq0IVUhYtYPGA3yC2ak&q=$search&limit=25&offset=$offset&rating=g&lang=pt&bundle=messaging_non_clips";
    }

    final url = Uri.parse(urlString);
    final response = await http.get(url);

    return json.decode(response.body);
  }

  int getCount(List data) {
    if (search == null) {
      return data.length;
    } else {
      return data.length + 1;
    }
  }
}
