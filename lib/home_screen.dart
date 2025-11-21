import 'package:flutter/material.dart';
import 'package:news_app/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  dynamic data;

  _getDataNews() {
    ApiServices().getNews().then((value) {
      setState(() {
        data = value;
      });
    });
  }

  @override
  void initState() {
    _getDataNews();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("News App"),
        centerTitle: true,
      ),
      body: data == null
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: data["articles"].length,
        itemBuilder: (context, index) {
          final article = data["articles"][index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: article["urlToImage"] != null
                  ? Image.network(
                article["urlToImage"],
                width: 60,
                fit: BoxFit.cover,
              )
                  : const Icon(Icons.image_not_supported),
              title: Text(article["title"] ?? "No Title"),
              subtitle: Text(article["source"]["name"] ?? "No Source"),
            ),
          );
        },
      ),
    );
  }
}
