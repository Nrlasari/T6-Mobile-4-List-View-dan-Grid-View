import 'package:flutter/material.dart';
import 'package:p6_katalogwisata/main.dart';
import 'package:p6_katalogwisata/detailPage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('World Travel'),
          backgroundColor: Colors.white,
          foregroundColor: const Color.fromARGB(255, 43, 80, 44),
          leading: Icon(Icons.explore),
          bottom: TabBar(
            labelColor: const Color.fromARGB(255, 43, 80, 44),
            unselectedLabelColor: const Color.fromARGB(255, 43, 80, 44),
            indicatorColor: const Color.fromARGB(255, 43, 80, 44),
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'List View'),
              Tab(icon: Icon(Icons.grid_on), text: 'Grid View'),
            ],
          ),
        ),
        body: TabBarView(children: [tampilanListView(), tampilanGridView()]),
      ),
    );
  }
}

Widget tampilanListView() {
  return ListView.builder(
    padding: EdgeInsets.all(20),
    itemCount: data_wisata.length,
    itemBuilder: (context, index) {
      final item = data_wisata[index];
      return InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailPage(item: item)),
          );
        },
        child: Card(
          elevation: 2,
          margin: EdgeInsets.only(bottom: 16),
          clipBehavior: .antiAlias,
          shape: RoundedRectangleBorder(borderRadius: .circular(20)),
          child: Stack(
            children: [
              Image.network(
                item['gambar']!,
                height: 200,
                width: double.infinity,
                fit: .cover,
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: .start,
                    mainAxisSize: .min,
                    children: [
                      Text(
                        item['nama']!,
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget tampilanGridView() {
  return GridView.builder(
    padding: EdgeInsets.all(12),
    itemCount: data_wisata.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.68,
    ),
    itemBuilder: (context, index) {
      final item = data_wisata[index];
      return InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailPage(item: item)),
          );
        },
        child: Card(
          elevation: 2,
          clipBehavior: .antiAlias,
          shape: RoundedRectangleBorder(borderRadius: .circular(20)),
          child: Stack(
            fit: .expand,
            children: [
              Image.network(
                item['gambar']!,
                height: 200,
                width: double.infinity,
                fit: .cover,
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: .start,
                    mainAxisSize: .min,
                    children: [
                      Text(
                        item['nama']!,
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
