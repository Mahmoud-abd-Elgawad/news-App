
import 'package:flutter/foundation.dart';

import '../api/ApiManager.dart';

import '../api/model/resonse/articles/Articles.dart';

class NewsListViewModel extends ChangeNotifier{
  NewsListState state = NewsListState();

  void getArticlesBySourceId(String sourceId) async {
    try{
      _sendState(
          NewsListState(
              state: ScreenState.loading,
              loadingMessage: "loading wait...")
      );

      var response = await ApiManager.getInstance().getArticles(sourceId);
      if (response.status == "ok") {
        _sendState(
            NewsListState(
              state: ScreenState.success,
              articles: response.articles,
            ));

      } else {
        _sendState(
            NewsListState(
              state: ScreenState.error,
              errorMessege: response.message,
            )
        );
      }
    }catch(e){
      _sendState(
          NewsListState(
            state: ScreenState.error,
            errorMessege: e.toString(),
          ));
    }
  }
  void _sendState(NewsListState newState) {
    state = newState;
    notifyListeners();
  }
}

enum ScreenState { initial, loading, success, error }

class NewsListState {
  ScreenState state = ScreenState.initial;
  List<Article>? articles;
  String? loadingMessage;
  String? errorMessege;

  NewsListState({
    this.state = ScreenState.initial,
    this.articles,
    this.loadingMessage,
    this.errorMessege,
  });

}

