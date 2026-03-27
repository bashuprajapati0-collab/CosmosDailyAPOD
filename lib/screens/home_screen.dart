import 'package:flutter/material.dart';
import '../app/routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NASA Explorer')),
      body: const Center(
        child: Text('Home: Today’s APOD will go here'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.today), label: 'Today'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Archive'),
          NavigationDestination(icon: Icon(Icons.star), label: 'Favourites'),
        ],
        onDestinationSelected: (index) {
          if (index == 0) return;
          if (index == 1) Navigator.pushNamed(context, Routes.archive);
          if (index == 2) Navigator.pushNamed(context, Routes.favourites);
        },
      ),
    );
  }
}
