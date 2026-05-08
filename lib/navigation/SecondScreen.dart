import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Photo Gallery'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: 1000,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                Image.network(
                  'https://picsum.photos/id/${index + 1}/400/300',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported),
                ),
                ListTile(
                  title: Text(
                    "Photo ${index + 1}",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  subtitle: const Text("From picsum.photos"),
                  trailing: const Icon(Icons.favorite_border),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
