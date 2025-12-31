import 'package:flutter/material.dart';
import 'package:news_app/data/models/news_model.dart';



@immutable
sealed class NewsListState {}

final class NewsListInitial extends NewsListState {}

final class NewsListLoading extends NewsListState {}

final class NewsListSuccess extends NewsListState {
  final List<NewsModel> newsList;
  NewsListSuccess(this.newsList);
}

final class NewsListError extends NewsListState {}