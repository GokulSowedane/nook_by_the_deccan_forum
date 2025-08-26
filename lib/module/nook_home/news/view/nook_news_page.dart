import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/news/controller/nook_news_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/news/view/nook_news_web_view_page.dart';

class NookNewsPage extends GetView<NookNewsController> {
  const NookNewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("News page")),
      backgroundColor: Colors.white,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: Text("Loading news... please wait..."));
        }

        if (controller.articles.isEmpty) {
          return const Center(child: Text("No News Found"));
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.separated(
              separatorBuilder: (_, __) => const Divider(),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.articles.length,
              itemBuilder: (context, index) {
                final article = controller.articles[index];
                return InkWell(
                  onTap: () {
                    Get.to(() => NewsWebViewPage(newsUrl: article.url ?? ''));
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Column(
                      children: [
                        if (article.urlToImage != null &&
                            article.urlToImage!.isNotEmpty &&
                            Uri.tryParse(
                                  article.urlToImage!,
                                )?.hasAbsolutePath ==
                                true)
                          Image.network(article.urlToImage!)
                        else
                          Image.asset("assets/download.png"),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            article.title ?? "No title available",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            article.description ?? "No description available",
                            style: const TextStyle(fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}
