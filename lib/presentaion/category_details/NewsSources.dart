
import 'package:flutter/material.dart';
import '../../api/ApiManager.dart' show ApiManager;
import '../../api/model/resonse/sources/Sources.dart';
import '../newslist_details_screen/ArticlesListWidget.dart';
import '../../View_Models/news_list_view.dart';

class NewsSourcesWidget extends StatefulWidget {
  List<Source> tabs;
  NewsSourcesWidget(this.tabs,{super.key});

  @override
  State<NewsSourcesWidget> createState() => _NewsSourcesWidgetState();
}

class _NewsSourcesWidgetState extends State<NewsSourcesWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.tabs.length,
        child: Column(
          children: [
            TabBar(
              onTap: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              tabAlignment: TabAlignment.start,
              dividerColor: Colors.transparent,
              labelStyle: TextStyle(fontSize: 16),
              unselectedLabelStyle: TextStyle(fontSize: 14),
              isScrollable: true,
              tabs: widget.tabs.map((source) => Tab(text: source.name)).toList(),
            ),
            Expanded(
              child:
              NewsListView(source: widget.tabs[selectedIndex]),

            ),
          ],
        )
          );

  }
}
