// lib/features/views/search_view.dart

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController controller = TextEditingController();
  final Dio dio = Dio();

  final String apiKey = '63aa4419858d479c956239e81944ed57';

  List<Map<String, dynamic>> articles = [];
  bool isLoading = false;
  bool searched = false;
  String? errorMessage;

  Future<void> search() async {
    final query = controller.text.trim();
    if (query.isEmpty) return;

    FocusScope.of(context).unfocus();
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await dio.get(
        'https://newsapi.org/v2/everything',
        queryParameters: {
          'q': query,
          'apiKey': apiKey,
          'sortBy': 'publishedAt',
          'pageSize': 30,
        },
      );
      final List list = response.data['articles'];
      articles = list
          .map((e) => Map<String, dynamic>.from(e))
          .where((e) => e['title'] != null && e['title'] != '[Removed]')
          .toList();
    } on DioException catch (e) {
      articles = [];
      errorMessage = e.response?.data?['message']?.toString() ??
          'تأكد من الاتصال بالإنترنت';
    } catch (e) {
      articles = [];
      errorMessage = e.toString();
    }

    setState(() {
      isLoading = false;
      searched = true;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('البحث')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => search(),
              decoration: InputDecoration(
                hintText: 'ابحث عن خبر... (مثلاً: football)',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: search,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(child: buildBody()),
          ],
        ),
      ),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (errorMessage != null) {
      return Center(
        child: Text(
          'حصل خطأ:\n$errorMessage',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.red),
        ),
      );
    }
    if (!searched) {
      return const Center(child: Text('اكتب كلمة واضغط بحث'));
    }
    if (articles.isEmpty) {
      return const Center(child: Text('مفيش نتائج، جرب كلمة تانية'));
    }
    return ListView.builder(
      itemCount: articles.length,
      itemBuilder: (context, index) {
        final article = articles[index];
        final image = article['urlToImage'];
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (image != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox(),
                  ),
                ),
              const SizedBox(height: 8),
              Text(
                article['title'] ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                article['description'] ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        );
      },
    );
  }
}