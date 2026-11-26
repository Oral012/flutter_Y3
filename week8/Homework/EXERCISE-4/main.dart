import 'package:flutter/material.dart';

import 'jokes.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: appColor,
          title: const Text("Favorite Jokes"),
        ),
        body: JokerApp()
        ),
      ),
    );




class JokerApp extends StatefulWidget {
  const new({super.key});

  @override
  State<JokerApp> createState() => _JokerAppState();
}

class _JokerAppState extends State<JokerApp> {
  Joke? favoriteJoke;
  void handleFavorite(Joke joke){
    setState(() => favoriteJoke = joke);
  }
  @override
  Widget build(BuildContext context) {
    return ListView(
          children: jokes.map((joke)=>
                            JokeCard(onFavoriteClick: ()=>handleFavorite(joke), joke: joke, isFavorite: favoriteJoke==joke )).toList());
  }
}

class JokeCard extends StatelessWidget {
  const JokeCard({
    super.key, required this.onFavoriteClick, required this.joke, required this.isFavorite,
  });
  final VoidCallback onFavoriteClick;
  final Joke joke;
  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 0.5, color: Colors.grey),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
           Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  joke.title,
                  style: TextStyle(
                      color: appColor, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10.0),
                 Text(joke.description)
              ],
            ),
          ),
          IconButton(
              onPressed: onFavoriteClick,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.grey,
              ))
        ],
      ),
    );
}
}

