import 'package:flutter/material.dart';
import 'package:view/widgets/gridview.dart';
import 'package:view/widgets/listview.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          title: const Text(
            'Katalog Wisata Indonesia',
            style: TextStyle(
              color: Color(0xFF0277BD),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Color(0xFF0277BD),
            labelColor: Color(0xFF0277BD),
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(icon: Icon(Icons.view_list), text: 'List View'),
              Tab(icon: Icon(Icons.grid_view_rounded), text: 'Grid View'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: listview(),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: gridview(),
            ),
          ],
        ),
      ),
    );
  }
}
