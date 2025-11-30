
import 'package:flutter/foundation.dart';

import '../../api/ApiManager.dart';
import '../../api/model/resonse/sources/Sources.dart';

class CategoryDetailsViewModel extends ChangeNotifier {
  CategoryDetailsState state = CategoryDetailsState();

  void getNewsSources(String categoryId) async {
    try{
      _sendState(
        CategoryDetailsState(
      state: ScreenState.loading,
      loadingMessage: "loading wait...")
    );

    var response = await ApiManager.getInstance().getNewsSources(categoryId);
    if (response.status == "ok") {
      _sendState(
        CategoryDetailsState(
        state: ScreenState.success,
        sources: response.sources,
        ));

    } else {
      _sendState(
      CategoryDetailsState(
      state: ScreenState.error,
      errorMessege: response.message,
      )
      );
      }
    }catch(e){
        _sendState(
            CategoryDetailsState(
              state: ScreenState.error,
              errorMessege: e.toString(),
            ));
      }
    }
  void _sendState(CategoryDetailsState newState) {
      state = newState;
      notifyListeners();
  }
}

enum ScreenState { initial, loading, success, error }

class CategoryDetailsState {
  ScreenState state = ScreenState.initial;
  List<Source>? sources;
  String? loadingMessage;
  String? errorMessege;

  CategoryDetailsState({
    this.state = ScreenState.initial,
    this.sources,
    this.loadingMessage,
    this.errorMessege,
  });

}
