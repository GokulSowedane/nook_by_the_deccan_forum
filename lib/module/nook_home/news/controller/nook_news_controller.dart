import 'dart:developer';

import 'package:get/get.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:nook_by_the_deccan_forum/core/constants/news.dart';
import 'package:nook_by_the_deccan_forum/data/models/news/news_model.dart';

class NookNewsController extends GetxController {
  RxBool isLoading = false.obs;
  RxList<Article> articles = <Article>[].obs;

  @override
  void onInit() {
    super.onInit();
    getAllNews();
  }

  Future<void> getAllNews() async {
    isLoading.value = true;
    articles.clear();

    try {
      final url = Uri.https(
        NewsApiContants.newsBaseUrl,
        NewsApiContants.newsEverything,
        {"q": "uk"},
      );

      log('Fetching: $url');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer ${NewsApiContants.newsApiKey}',
        },
      );

      if (response.statusCode == 200) {
        final newsModel = newsModelFromJson(response.body);

        // Filter out removed news
        newsModel.articles.removeWhere(
          (e) =>
              (e.title?.contains("[Removed]") ?? false) &&
              (e.description?.contains("[Removed]") ?? false),
        );

        articles.addAll(newsModel.articles);
      } else {
        log("Failed to load news: ${response.statusCode}");
      }
    } catch (e) {
      log("Error fetching news: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
