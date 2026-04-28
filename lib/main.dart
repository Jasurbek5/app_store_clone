import 'package:flutter/material.dart';

void main() {
  runApp(AppStoreClone());
}

class AppStoreClone extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Store Clone',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  final List<Widget> pages = [
    HomePage(),
    SearchPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.apps),
            label: "Today",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> apps = [
    {
      "name": "Instagram",
      "desc": "Share photos & videos",
      "image": "https://cdn-icons-png.flaticon.com/512/174/174855.png",
    },
    {
      "name": "Telegram",
      "desc": "Fast messaging app",
      "image": "https://cdn-icons-png.flaticon.com/512/2111/2111646.png",
    },
    {
      "name": "TikTok",
      "desc": "Short video platform",
      "image": "https://cdn-icons-png.flaticon.com/512/3046/3046121.png",
    },
    {
      "name": "WhatsApp",
      "desc": "Chat with friends",
      "image": "https://cdn-icons-png.flaticon.com/512/733/733585.png",
    },
    {
      "name": "YouTube",
      "desc": "Watch and create videos",
      "image": "https://cdn-icons-png.flaticon.com/512/1384/1384060.png",
    },
    {
      "name": "Spotify",
      "desc": "Listen to music & podcasts",
      "image": "https://cdn-icons-png.flaticon.com/512/174/174872.png",
    },
    {
      "name": "Netflix",
      "desc": "Movies and TV shows",
      "image": "https://cdn-icons-png.flaticon.com/512/5977/5977590.png",
    },
    {
      "name": "Facebook",
      "desc": "Connect with people",
      "image": "https://cdn-icons-png.flaticon.com/512/733/733547.png",
    },
    {
      "name": "Twitter (X)",
      "desc": "What's happening now",
      "image": "https://cdn-icons-png.flaticon.com/512/733/733579.png",
    },
    {
      "name": "Snapchat",
      "desc": "Fast and fun communication",
      "image": "https://cdn-icons-png.flaticon.com/512/1000/1000966.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Today"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Featured Apps",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ...apps.map((app) {
            return AppCard(app: app);
          }).toList(),
        ],
      ),
    );
  }
}

class AppCard extends StatelessWidget {
  final Map<String, String> app;

  const AppCard({required this.app});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.network(
            app["image"]!,
            width: 60,
            height: 60,
          ),
        ),
        title: Text(
          app["name"]!,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(app["desc"]!),
        trailing: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("${app['name']} installing...")),
            );
          },
          child: const Text("GET"),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailPage(app: app),
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Map<String, String> app;

  const DetailPage({required this.app});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(app["image"]!, width: 120),
            const SizedBox(height: 20),
            Text(
              app["name"]!,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              app["desc"]!,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${app['name']} installed!")),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Install"),
            )
          ],
        ),
      ),
    );
  }
}

class SearchPage extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Search apps or games...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Search results will appear here",
              style: TextStyle(color: Colors.grey),
            )
          ],
        ),
      ),
    );
  }
}
