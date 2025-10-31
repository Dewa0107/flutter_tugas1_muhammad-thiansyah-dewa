import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MovieLayout(), // ❌ hapus const di sini
    );
  }
}

class MovieLayout extends StatelessWidget {
  // 🔹 Daftar gambar
  final List<String> nowPlaying = [
    'assets/images/deadpool.jpg',
    'assets/images/avatar.jpeg',
    'assets/images/spiderman.jpeg',
  ];

  final List<String> trending = [
    'assets/images/badboys.jpeg',
    'assets/images/guardian.jpg',
    'assets/images/joker.jpg',
  ];

  final List<String> popular = [
    'assets/images/fallout.jpg',
    'assets/images/inception.jpg',
    'assets/images/dune.jpeg',
  ];

  final List<String> topRated = [
    'assets/images/perfectdays.jpeg',
    'assets/images/titanic.jpg',
    'assets/images/darkknight.jpg',
  ];

  MovieLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle('Now Playing'),
            CarouselSlider(
              options: CarouselOptions(
                height: 220,
                enlargeCenterPage: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
              ),
              items: nowPlaying.map((img) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(img, fit: BoxFit.cover, width: 1000),
                );
              }).toList(),
            ),
            sectionTitle('Trending'),
            horizontalList(trending),
            sectionTitle('Popular'),
            horizontalList(popular),
            sectionTitle('Top Rated'),
            horizontalList(topRated),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget horizontalList(List<String> images) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(6.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(images[index], fit: BoxFit.cover, width: 110),
            ),
          );
        },
      ),
    );
  }
}
