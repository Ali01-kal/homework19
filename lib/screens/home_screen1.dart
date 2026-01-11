import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> images = [
      'assets/images/image.png',
      'assets/images/mona_lisa.jpg.webp',
      'https://i.ytimg.com/vi/qcV8rsobcF0/maxresdefault.jpg',
      'https://avatars.mds.yandex.net/i?id=82a58e5b294bdf5fb17f4943fc15196d_sr-7663084-images-thumbs&n=13',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gallery App'),
        centerTitle: true,
        actions: const [
          Icon(Icons.image, size: 30, color: Colors.white),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.count(
          crossAxisCount: 2, 
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          children: images.map((img) {
          
            return Container(
              height: 150,
              color: Colors.grey[300],
              child: img.startsWith('http')
                  ? Image.network(img, fit: BoxFit.cover)
                  : Image.asset(img, fit: BoxFit.cover),
            );
          }).toList(),
        ),
      ),
    );
  }
}