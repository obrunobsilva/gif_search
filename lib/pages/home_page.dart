import 'package:flutter/material.dart';
import 'package:gif_search/pages/gif_page.dart';
import 'package:gif_search/repositories/gif_search_repository.dart';
import 'package:gif_search/repositories/share_gif.dart';
import 'package:gif_search/widgets/custom_text_form_field.dart';
import 'package:transparent_image/transparent_image.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GifSearchRepository repository = GifSearchRepository();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _searchController.addListener(() {
      final text = _searchController.text;
      setState(() {
        repository.search = text.isEmpty ? null : text;
        repository.offset = 0;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Image.network(
          "https://developers.giphy.com/branch/master/static/header-logo-0fec0225d189bc0eae27dac3e3770582.gif",
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: CustomTextFormField(
              labelText: "Pesquise aqui",
              border: const OutlineInputBorder(),
              onFieldSubmitted: (text) {
                setState(() {
                  repository.search = text.isEmpty ? null : text;
                  repository.offset = 0;
                });
              },
              controller: _searchController,
            ),
          ),
          Expanded(
            child: FutureBuilder(
              future: repository.getGifs(),
              builder: (context, snapshot) {
                switch (snapshot.connectionState) {
                  case ConnectionState.waiting:
                  case ConnectionState.none:
                    return Container(
                      width: 200,
                      height: 200,
                      alignment: Alignment.center,
                      child: const CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 5,
                      ),
                    );
                  default:
                    if (snapshot.hasError) {
                      return const Center(child: Text("Erro ao carregar GIFs"));
                    } else {
                      return _createGifTable(context, snapshot);
                    }
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _createGifTable(BuildContext context, AsyncSnapshot snapshot) {
    final gifs = snapshot.data["data"];
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: repository.getCount(gifs),
      itemBuilder: (context, index) {
        if (repository.search == null || index < gifs.length) {
          final gif = gifs[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => GifPage(gifData: gif)),
              );
            },
            onLongPress: () async {
              await shareGif(gif);
            },
            child: FadeInImage.memoryNetwork(
              placeholder: kTransparentImage,
              image: gif["images"]["fixed_height"]["url"],
              height: 300,
              fit: BoxFit.cover,
            ),
          );
        } else {
          return GestureDetector(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.arrow_forward, color: Colors.white, size: 70),
              ],
            ),
            onTap: () {
              setState(() {
                repository.offset += 25;
              });
            },
          );
        }
      },
    );
  }
}
