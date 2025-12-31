import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:news_app/data/dio_service.dart';
import 'package:news_app/data/models/news_model.dart';
import '../widgets/news_card.dart';
import 'news_detail_screen.dart';

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  List<NewsModel> newsList = [];
  String currentState = 'init';

  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getNewFromApi(searchedItem: 'egypt');
  }

  Future<void> _refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: Column(
              children: [
                const Text('Egypt Top News'),
                                const Text('no cupit used here', style: TextStyle(fontSize: 12, color: Colors.grey),),

              ],
            )),
            SizedBox(width: 50),
            Expanded(
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hint: Text(
                    'Type to search about any thing else..',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  suffix: IconButton(
                    icon: Icon(Icons.search),
                    iconSize: 32,
                    color: scheme.primary,
                    onPressed: () {
                      getNewFromApi(searchedItem: _searchController.text.isEmpty?'egypt':_searchController.text);
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        color: scheme.primary,
        onRefresh: _refresh,
        child: currentState == 'init'
            ? Center(
                child: Text(
                  'Welcome to news app, use search to see news',
                ),
              )
            : currentState == 'loading'
            ? Center(child: CircularProgressIndicator())
            : currentState == 'success'
            ? newsList.isEmpty
                  ? Center(
                      child: Text(
                        'No news available. please reload or try another keyword.',
                      ),
                    )
                  : Center(child:
                   Column(
                     children: [
                       Expanded(
                         child: ListView.separated(
                                   itemCount:newsList.length,
                                   separatorBuilder: (_, __) => const SizedBox(height: 8),
                                   itemBuilder: (context, index) {
                                     final a = newsList[index];
                                     return NewsCard(
                                       id: a.id,
                                       title: a.title,
                                       description: a.description,
                                       imageUrl: a.imageUrl,
                                       source: a.source,
                                       publishedAt: a.publishedAt,
                                       onTap: () {
                                         Navigator.of(context).push(
                                           PageRouteBuilder(
                                             transitionDuration: const Duration(milliseconds: 400),
                                             pageBuilder: (_, __, ___) => NewsDetailScreen(article: a),
                                             transitionsBuilder: (_, anim, __, child) =>
                          FadeTransition(opacity: anim, child: child),
                                           ),
                                         );
                                       },
                                     );
                                   },
                                 ),
                       ),
                     ],
                   )
                          )
            : Center(child: Text('Error fetching news. Please try again.')),

      ),
    );
  }

  Future<void> getNewFromApi({required String searchedItem}) async {
    setState(() {
      currentState = 'loading';
    });

    try {
      final List<NewsModel> newsResponse = await DioService().getNews(
        searchedItem: searchedItem,
      );
      log(  'News Response: ${newsResponse[0].title}');

      setState(() {
        newsList = newsResponse;
        currentState = 'success';
        log('state updated to success with ${newsList.length} articles.');
      });
    } catch (error) {
      setState(() {
        currentState = 'error';
        log('state updated to error with ${newsList.length} articles.');

      });
    }
  }
}
