import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<void> shareGif(Map gifData) async {
  final url = gifData["images"]["fixed_height"]["url"];

  final response = await http.get(Uri.parse(url));

  final tempDir = await getTemporaryDirectory();
  final file = File('${tempDir.path}/shared.gif');
  await file.writeAsBytes(response.bodyBytes);

  await SharePlus.instance.share(ShareParams(files: [XFile(file.path)]));

  if (await file.exists()) {
    await file.delete();
  }
}
