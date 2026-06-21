import 'package:flutter/material.dart';
import 'package:newsapp/Models/model.dart';
import 'package:newsapp/Widgets/artical_contr.dart';
import 'package:newsapp/servis/api_service.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticalList extends StatefulWidget {
  final String categorymodel;
  const ArticalList({super.key, required this.categorymodel});
  @override
  State<ArticalList> createState() => _ArticalListState();
}

class _ArticalListState extends State<ArticalList> {
  List<Articlemodel> articles = [];
  late Future<List<Articlemodel>> f;
  int currentPage = 1;
  int pageSize = 10;
  int totalResulte = 0;
  bool isLoading = false;
  bool isLoadMore = false;
  bool isHasMore = false;

  Future fristload() async {
    setState(() {
      isLoading = true;
    });
    ApiService.fetchNews(
          widget.categorymodel,
          country: 'us',
          page: currentPage,
          pageSize: pageSize,
        )
        .then((value) {
          setState(() {
            articles = value.articles;
            totalResulte = value.totalResults;
            isHasMore = articles.length < totalResulte;
            isLoading = false;
          });
        })
        .catchError((error) {
          setState(() {
            isLoading = false;
          });
          // Handle error
        });
  }

  Future nextload() async {
    if (isLoadMore || !isHasMore) return;
    setState(() {
      isLoadMore = true;
    });
    currentPage++;
    ApiService.fetchNews(
          widget.categorymodel,
          country: 'us',
          page: currentPage,
          pageSize: pageSize,
        )
        .then((value) {
          setState(() {
            articles.addAll(value.articles);
            isHasMore = articles.length < totalResulte;
            isLoadMore = false;
          });
        })
        .catchError((error) {
          setState(() {
            isLoadMore = false;
          });
          // Handle error
        });
  }

  ScrollController scrollcontroller = ScrollController();

  void onscroll() {
    if (scrollcontroller.position.pixels >=
        scrollcontroller.position.maxScrollExtent - 400) {
      nextload();
    }
  }

  @override
  void initState() {
    super.initState();
    fristload();
    scrollcontroller.addListener(onscroll);
  }

  openurl(String url) async {
    final uri = Uri.parse(url);
    if (!await (launchUrl(uri, mode: LaunchMode.externalApplication))) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: fristload,
      child: ListView.builder(
        controller: scrollcontroller,
        physics: AlwaysScrollableScrollPhysics(),
        itemCount: articles.length + (isHasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < articles.length) {
            return InkWell(
              onTap: () {
                if (articles[index].url != null) {
                  openurl(articles[index].url!);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('This article does not have a link.'),
                    ),
                  );
                }
              },
              child: HomeContaner(articlemodel: articles[index]),
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
