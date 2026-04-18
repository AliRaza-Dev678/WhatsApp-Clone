import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: const Text('WhatsApp', style: TextStyle(fontSize: 30)),
          bottom: const TabBar(
            tabs: [
              Tab(child: Icon(Icons.camera_alt)),
              Tab(child: Text('Chats')),
              Tab(child: Text('Status')),
              Tab(child: Text('Calls')),
            ],
          ),
          actions: [
            const Icon(Icons.search),
            const SizedBox(width: 10),
            PopupMenuButton(
              icon: const Icon(Icons.more_vert_outlined),
              itemBuilder: (context) => [
                const PopupMenuItem(value: '1', child: Text('New Group')),
                const PopupMenuItem(value: '2', child: Text('Settings')),
                const PopupMenuItem(value: '3', child: Text('Logout')),
              ],
            ),
            const SizedBox(width: 10),
          ],
        ),
        body: TabBarView(
          children: [
            const Center(child: Text('Camera')),
            ListView.builder(
              itemCount: 50,
              itemBuilder: (context, index) {
                return const ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('images/Profile Pic.jpeg'),
                  ),
                  title: Text('Ali Raza Baloch'),
                  subtitle: Text('I am a Flutter Developer'),
                  trailing: Text('4:45 PM'),
                );
              },
            ),
            ListView.builder(
              itemCount: 50,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('New Updates'),
                        ListTile(
                          leading: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.green, width: 3),
                            ),
                            child: const CircleAvatar(
                              backgroundImage: AssetImage('images/Profile Pic.jpeg'),
                            ),
                          ),
                          title: const Text('Ali Raza Baloch'),
                          subtitle: const Text('30min ago'),
                        ),
                      ],
                    ),
                  );
                } else {
                  return ListTile(
                    leading: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.green, width: 3),
                      ),
                      child: const CircleAvatar(
                        backgroundImage: AssetImage('images/Profile Pic.jpeg'),
                      ),
                    ),
                    title: const Text('Ali Raza Baloch'),
                    subtitle: const Text('30min ago'),
                  );
                }
              },
            ),
            ListView.builder(
              itemCount: 50,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: AssetImage('images/Profile Pic.jpeg'),
                  ),
                  title: const Text('Ali Raza Baloch'),
                  subtitle: Text(index / 2 == 0 ? 'You missed an audio call' : 'You missed a video call'),
                  trailing: Icon(index / 2 == 0 ? Icons.phone : Icons.video_call),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
