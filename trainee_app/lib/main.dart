import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.1),
          ),
          child: PopupMenuButton<String>(
            icon: const Icon(Icons.menu, color: Colors.white),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onSelected: (value) {
              if (value == "setting") {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Klik Setting")),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "setting",
                child: Text("Setting"),
              ),
            ],
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.1),
            ),
            child: IconButton(
              icon: const Icon(Icons.person, color: Colors.white),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Klik Avatar")),
                );
              },
            ),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SearchBarSection(),
          SizedBox(height: 20),
          CategorySection(),
          SizedBox(height: 20),
          TrendingSection(),
          SizedBox(height: 20),
          MostActiveSection(),
        ],
      ),

      bottomNavigationBar: const BottomNavBar(),
    );
  }
}

class SearchBarSection extends StatelessWidget {
  const SearchBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: "Search by music",
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.transparent,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(120),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ["All", "Blues", "Hip Hop", "Trending", "Party", "Rap", "R & B", "Indie", "Alternative"];

    return SizedBox(
      height: 40,
      child: ScrollConfiguration(
        behavior: const MaterialScrollBehavior().copyWith(
          dragDevices: {
            PointerDeviceKind.touch,
            PointerDeviceKind.mouse,
          },
        ),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Chip(
              label: Text(categories[index]),
              backgroundColor:
                  index == 0 ? Colors.pinkAccent : Colors.grey[800],
              shape: const StadiumBorder(),
              labelStyle: const TextStyle(color: Colors.white),
            );
          },
          separatorBuilder: (context, index) => const SizedBox(width: 20),
          itemCount: categories.length,
        ),
      ),
    );
  }
}



class TrendingSection extends StatelessWidget {
  const TrendingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Trending Now", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        SizedBox(
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              buildTrendingCard("Flatline", "Justin Bieber"),
              buildTrendingCard("Don't", "Bryson Tiller"),
              buildTrendingCard("B.E.D", "Jacquees"),
              buildTrendingCard("You", "Lloyd"),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildTrendingCard(String title, String artist) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        color: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.music_note, size: 60, color: Colors.pinkAccent),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(artist, style: TextStyle(color: Colors.grey[400])),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow),
              label: const Text("Play"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
            ),
          ],
        ),
      ),
    );
  }
}

class MostActiveSection extends StatelessWidget {
  const MostActiveSection({super.key});

  @override
  Widget build(BuildContext context) {
    final songs = [
      {"title": "Million Reasons", "album": "Album 2023"},
      {"title": "Halo", "album": "Album 2022"},
      {"title": "Million Reasons", "album": "Album 2023"},
      {"title": "Halo", "album": "Album 2022"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Most Active", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ...songs.map((song) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const CircleAvatar(child: Icon(Icons.person)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(song["title"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(song["album"]!, style: TextStyle(color: Colors.grey[400])),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
                    child: const Text("Play"),
                  )
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.black,
      selectedItemColor: Colors.pinkAccent,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
      ],
    );
  }
}

