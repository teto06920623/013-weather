import 'package:flutter/material.dart';
import 'package:newsapp/Widgets/artical_list.dart';
import 'package:newsapp/Widgets/custom_drawer.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        drawer: const CustomDrawer(),
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: const Color(0xFF14142B),
          title: Center(
            child: const Text(
              'News App',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                // الكود اللي هيشتغل لما تضغط على البحث
              },
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Sports'),
              Tab(text: 'Science'),
              Tab(text: 'Business'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ArticalList(categorymodel: 'sports'),
            ArticalList(categorymodel: 'science'),
            ArticalList(categorymodel: 'business'),
          ],
        ),
      ),
    );
  }
}
