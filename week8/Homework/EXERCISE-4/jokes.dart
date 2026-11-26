class Joke {
final String title;
final String description;

  new({required this.title, required this.description});
}

List<Joke> jokes = [
  for(int i=0; i<20; i++) Joke(title: 'title${i+1}', description: 'description${i+1}')
];