import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DefaultTabController(
              length: 3,
              child: TabBar(
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.greenAccent,
                tabs: [
                  Tab(text: 'EXPLORE'),
                  Tab(text: 'GROUPS'),
                  Tab(text: 'FOLLOWING'),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  exploreCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget exploreCard() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Card(
        color: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/eggs.jpg', height: 500, width: 100),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: Row(
                children: [
                  const Icon(Icons.visibility, color: Colors.grey, size: 18),
                  const SizedBox(width: 4),
                  const Text('11.3K', style: TextStyle(color: Colors.white70)),
                  const SizedBox(width: 16),
                  const Icon(Icons.comment, color: Colors.grey, size: 18),
                  const SizedBox(width: 4),
                  const Text('64', style: TextStyle(color: Colors.white70)),
                  const SizedBox(width: 16),
                  const Icon(Icons.upload, color: Colors.grey, size: 18),
                  const Spacer(),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.autorenew, size: 18),
                    label: const Text('REMIX (3)'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundImage: AssetImage('assets/images/eggs.jpg'),
                  ),
                  SizedBox(width: 8),
                  Text('Sam', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 1),
              child: Text('This is the variant description…', style: TextStyle(color: Colors.white70)),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}