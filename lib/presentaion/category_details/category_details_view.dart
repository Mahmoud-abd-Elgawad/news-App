import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/category_model.dart';
import 'NewsSources.dart';
import 'category_details_view_model.dart';

class CategoryDetailsView extends StatelessWidget {
  CategoryModel? category;
  CategoryDetailsViewModel vm = CategoryDetailsViewModel() ;

  CategoryDetailsView({super.key,required this.category}){
       vm.getNewsSources(category?.id ?? "");
     }


  @override
  Widget build(BuildContext context) {
    return
      ChangeNotifierProvider(
         create : (context) => vm,
           child: Scaffold(
                   body:
                  Consumer<CategoryDetailsViewModel>(builder: (
                      context, viewModel, child) {
                    var screenState =  viewModel.state;
                    switch(screenState.state){
                      case ScreenState.initial:
                      case ScreenState.loading:{
                        return Center(child: CircularProgressIndicator());
                      }
                      case ScreenState.error:{
                        return Center(child: Text(screenState.errorMessege ?? "Something went wrong"));
                      }
                      case ScreenState.success:{
                        return NewsSourcesWidget(screenState.sources ?? []);
                      }
                    }
                  }),
            ),
         );
  }
}

