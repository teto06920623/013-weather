import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Models/model.dart';

class HomeContaner extends StatelessWidget {
  final Articlemodel articlemodel;

  const HomeContaner({super.key, required this.articlemodel});

  @override
  Widget build(BuildContext context) {
    final hasValidPath =
        articlemodel.urlToImage != null &&
        articlemodel.urlToImage!.isNotEmpty &&
        articlemodel.urlToImage != 'No image available' &&
        (Uri.tryParse(articlemodel.urlToImage!)?.hasAbsolutePath ?? false);

    return Padding(
      padding: const EdgeInsets.all(15),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              hasValidPath
                  ? CachedNetworkImage(
                      imageUrl: articlemodel.urlToImage!,
                      fit: BoxFit.cover,
                      placeholder: (context, url) =>
                          const Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) => Image.asset(
                        'assets/images/default_image.webp',
                        fit: BoxFit.cover,
                      ),
                    )
                  : Image.asset(
                      'assets/images/default_image.webp',
                      fit: BoxFit.cover,
                    ),
              SizedBox(height: 10),
              Text(
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                articlemodel.title,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                articlemodel.content,
                style: TextStyle(
                  fontSize: 16,
                  color: const Color.fromARGB(255, 93, 93, 93),
                ),
              ),
              SizedBox(height: 10),
              Text(
                articlemodel.publishedAt,
                style: TextStyle(
                  fontSize: 14,
                  color: const Color.fromARGB(255, 83, 83, 83),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
