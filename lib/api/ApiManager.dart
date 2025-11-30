import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:test2/api/model/resonse/articles/ArticlesResponse.dart';
// هذا السطر لم يعد مستخدماً ويمكن حذفه إذا كنت لا تستخدم ApiConfig في أي مكان آخر
// import 'api_config.dart' show ApiConfig;
import 'model/resonse/search/SearchResponse.dart';
import 'model/resonse/sources/SourcesResponse.dart';

class ApiManager {
  static const String _baseUrl = "newsapi.org";
  static const String _sourceApi = "v2/top-headlines/sources";
  static const String _articlesApi = "v2/everything";
  static const String _apiKey = "159eba0b4cd844979a1860eed25e8430";

  ApiManager._();
  static ApiManager? _instance;

  static ApiManager getInstance() {
    _instance ??= ApiManager._();
    return _instance!;
  }

  Future<SourceResponse> getNewsSources(String category) async {
    var params = {"category": category, "apiKey": _apiKey};
    var uri = Uri.https(_baseUrl, _sourceApi, params);
    var response = await http.get(
      uri,
    );
    print("sources Api ${response.statusCode}");
    print("sources Api ${response.body}");
    var json = jsonDecode(response.body);
    SourceResponse sourceResponse = SourceResponse.fromJson(json);
    return sourceResponse;
  }

  Future<ArticlesResponse> getArticles(String sourceId) async {
    var params = {"sources": sourceId, "apiKey": _apiKey};

    var uri = Uri.https(_baseUrl, _articlesApi, params);
    var response = await http.get(uri);
    print("articles Api ${response.statusCode}"); // تم تصحيح sources إلى articles
    print("articles Api Body ${response.body}"); // تم تصحيح sources إلى articles
    var json = jsonDecode(response.body);
    ArticlesResponse articlesResponse = ArticlesResponse.fromJson(json);
    return articlesResponse;
  }

  Future<SearchResponse> getArticlesBySearch(String q) async {
    // --- بداية الكود المضاف ---
    // إذا كانت قيمة البحث فارغة، قم بإرجاع قائمة فارغة لتجنب خطأ من الـ API
    if (q.isEmpty) {
      // نرجع كائن من نوع SearchResponse لأن هذا هو ما تتوقعه الدالة
      return SearchResponse(status: 'ok', totalResults: 0, articles: []);
    }
    // --- نهاية الكود المضاف ---

    var params = {"q": q, "language": 'en', "apiKey": _apiKey};
    var uri = Uri.https(_baseUrl, _articlesApi, params);
    var response = await http.get(
      uri,
    );
    print("Search Api ${response.statusCode}");
    print("Search Api Body ${response.body}");
    var json = jsonDecode(response.body);
    // تأكد من أن كلاس SearchResponse مطابق لما يرجعه الـ API
    SearchResponse searchResponse = SearchResponse.fromJson(json);

    return searchResponse;
  }
}
