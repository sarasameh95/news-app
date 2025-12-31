import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:news_app/cupit/cupit_state.dart';
import 'package:news_app/cupit/news_list_cupit.dart';
import 'package:news_app/data/dio_service.dart';
import 'package:news_app/data/models/news_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/news_card.dart';
import 'news_detail_screen.dart';

class CupitNewsListScreen extends StatefulWidget {
  const CupitNewsListScreen({super.key});

  @override
  State<CupitNewsListScreen> createState() => _CupitNewsListScreenState();
}

class _CupitNewsListScreenState extends State<CupitNewsListScreen> {

  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<NewsListCubit>().getNewFromApi(searchedItem: 'egypt');
  }


  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return BlocListener<NewsListCubit, NewsListState>(
      listener: (context, state) {
        if (state is NewsListSuccess) {
          _searchController.clear();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: Column(
                children: [
                  const Text('Egypt Top News'),
                  const Text('using cupit here', style: TextStyle(fontSize: 12, color: Colors.grey),),
                ],
              )),
              SizedBox(width: 50),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hint: Text(
                      'Search about any thing else..',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    suffix: IconButton(
                      icon: Icon(Icons.search),
                      iconSize: 32,
                      color: scheme.primary,
                      onPressed: () {
                        context.read<NewsListCubit>().getNewFromApi(
                          searchedItem: _searchController.text.isEmpty? 'egypt':_searchController.text);
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        body: 
        BlocBuilder<NewsListCubit, NewsListState>(
          builder: (context, state) {
            if (state is NewsListInitial) {
              return Center(
                    child: Text(
                      'Welcome to news app, use search to see news',
                    ),
                  );
            } else if (state is NewsListLoading) {
              return  Center(child: CircularProgressIndicator());
            }else if (state is NewsListSuccess) {
                final newsList = state.newsList;
              return newsList.isEmpty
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
                              );
            }
              else
                return Center(child: Text('Error fetching news. Please try again.'));
          },
                
         )
        ),
      );
  }

  
}
