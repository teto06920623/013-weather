class Articlemodel {
  final String title;
  final String content;
  final String source;
  final String author;
  final String publishedAt;
  final String? urlToImage;
  final String? url;

  Articlemodel({
    required this.title,
    required this.content,
    required this.source,
    required this.author,
    required this.publishedAt,
    required this.urlToImage,
    required this.url,
  });

  factory Articlemodel.fromJson(Map<String, dynamic> json) {
    return Articlemodel(
      title: json['title'] ?? 'No title available',
      content: json['content'] ?? 'No content available',
      source: json['source']['name'] ?? 'Unknown source',
      author: json['author'] ?? 'Unknown author',
      publishedAt: json['publishedAt'] ?? 'No date available',
      urlToImage: json['urlToImage'] ?? 'No image available',
      url: json['url'] ?? 'No URL available',
    );
  }
}
