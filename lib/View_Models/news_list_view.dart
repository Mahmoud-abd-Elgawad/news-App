
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';import 'package:test2/api/model/resonse/sources/Sources.dart';
import 'package:test2/View_Models/news_list_viewModel.dart';import '../presentaion/newslist_details_screen/ArticlesListWidget.dart';

class NewsListView extends StatefulWidget {
   final Source source;
  late NewsListViewModel vm;
   NewsListView({required this.source,Key? key}): super( key : key ){
     vm = NewsListViewModel();
     vm.getArticlesBySourceId(source.id ?? "");
   }

  @override
  State<NewsListView> createState() => _NewsListViewState();
}

class _NewsListViewState extends State<NewsListView> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
        value: widget.vm,
        child: Consumer<NewsListViewModel>(builder: (context, viewModel, child) {
          var screenState = viewModel.state;
          switch(screenState.state){
            case ScreenState.initial:
              case ScreenState.loading:{
            return Center(child: CircularProgressIndicator());
          }
          case ScreenState.error:{
            return Center(child: Text(screenState.errorMessege ?? "Something went wrong"));
          }

        case ScreenState.success:{
          return ArticlesListWidget(screenState.articles ?? []);
        }
      }
    }));

  }
}
