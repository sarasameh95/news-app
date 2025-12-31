import 'package:bloc/bloc.dart';
import 'package:news_app/cupit/cupit_state.dart';
import 'package:news_app/data/dio_service.dart';
import 'package:news_app/data/models/news_model.dart';

class NewsListCubit extends Cubit<NewsListState> {
  NewsListCubit() : super(NewsListInitial());

  Future<void> getNewFromApi({required String searchedItem}) async {
    emit(NewsListLoading());

    try {
      final List<NewsModel> newsResponse = await DioService().getNews(
        searchedItem: searchedItem,
      );

      emit(NewsListSuccess(newsResponse));
    } catch (error) {
      emit(NewsListError());
    }
  }
}