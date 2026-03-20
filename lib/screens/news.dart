import 'package:flutter/material.dart';
import 'package:newsapp/Models/model.dart';

class News extends StatefulWidget {
  final Article article;
  const News({super.key, required this.article});
  @override
  State<News> createState() => _NewsState();
}

class _NewsState extends State<News> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.article.title)),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Image.network(
              widget.article.urlToImage ?? 'https://via.placeholder.com/150',
            ),
            SizedBox(height: 10),
            Text(
              widget.article.author ?? 'No author available',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              widget.article.description ?? 'No description available',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
