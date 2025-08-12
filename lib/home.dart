import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_demo/auth_service.dart';
import 'package:flutter_demo/loading_indicator.dart';
import 'package:flutter_demo/news_item.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = PageController();
  late Future<List<NewsItem>> newsItems;

  Future<List<NewsItem>> fetchNews() async {
    final response = await http.get(
      Uri.parse(
        'https://w-api.baomoi.com/api/v1/user/get/contents-recommend?itemSizeLimit=3&pageType=1&ctime=1754984790&version=0.7.35&sig=e93962e63122b79d30e0d23b14974068ef9cb700594fca79465a964c13bceaa1&apiKey=kI44ARvPwaqL7v0KuDSM0rGORtdY1nnw',
      ),
    );
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body)['data']['items'];
      return jsonList.map((json) => NewsItem.fromJson(json)).toList();
    } else {
      throw Exception('Đã có lỗi khi tải tin');
    }
  }

  @override
  void initState() {
    super.initState();
    newsItems = fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: <Widget>[
          ElevatedButton(
            onPressed: () async {
              await authService.value.signOut();
            },
            child: Text('Đăng xuất'),
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder(
          future: newsItems,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Padding(
                padding: const EdgeInsets.all(10),
                child: PageView(
                  scrollDirection: Axis.vertical,
                  controller: controller,
                  children: snapshot.data!,
                ),
              );
            } else if (snapshot.hasError) {
              throw Exception('${snapshot.error}');
            }

            return const LoadingIndicator();
          },
        ),
      ),
    );
  }
}
