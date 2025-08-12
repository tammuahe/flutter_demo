import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NewsItem extends StatelessWidget {
  final int id;
  final DateTime? date;
  final String title;
  final String url;
  final String? thumb;
  final String? desc;

  NewsItem({
    required this.id,
    this.date,
    required this.title,
    required this.url,
    this.thumb,
    this.desc,
  }) : super(key: ValueKey<int>(id));

  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'id': int id,
        'title': String title,
        'date': int date,
        'url': String url,
        'thumb': String thumb,
        'description': String desc,
      } =>
        NewsItem(
          id: id,
          title: title,
          date: DateTime.fromMillisecondsSinceEpoch(date * 1000),
          url: url,
          thumb: thumb,
          desc: desc,
        ),
      _ => throw const FormatException('Đã có lỗi khi tải tin mới'),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              DateFormat('dd/MM/yyyy').format(date!),
              style: TextTheme.of(context).bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            SizedBox(height: 20),
            Text(
              title,
              style: TextTheme.of(context).headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            SizedBox(height: 10),
            Image(image: NetworkImage(thumb!)),
            SizedBox(height: 10),
            Text(
              desc!,
              style: TextTheme.of(context).bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
