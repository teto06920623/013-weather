import 'package:newsapp/Models/model.dart';

class ApiRespond {

   int totalResults;
   List<Articlemodel> articles;

  ApiRespond({
    required this.totalResults,
    required this.articles,
  });

  factory ApiRespond.fromJson(Map<String, dynamic> json) {
    return ApiRespond(
      totalResults: json["totalResults"] ?? 0,
      articles: (json["articles"] as List<dynamic>?)
              ?.map((item) => Articlemodel.fromJson(item))
              .toList() ??
          [],
    );
  }

}