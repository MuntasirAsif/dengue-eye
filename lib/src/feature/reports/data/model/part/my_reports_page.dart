part of '../report_models.dart';

class MyReportsPage {
  final List<MyReportItem> items;
  final int? total;
  final int? page;
  final int? pageSize;
  final bool hasMore;

  const MyReportsPage({
    this.items = const [],
    this.total,
    this.page,
    this.pageSize,
    this.hasMore = false,
  });

  factory MyReportsPage.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'] ?? json['reports'] ?? json['data'];
    final list = rawItems is List
        ? rawItems
            .whereType<Map>()
            .map((e) => MyReportItem.fromJson(e.cast<String, dynamic>()))
            .toList()
        : <MyReportItem>[];
    return MyReportsPage(
      items: list,
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['page_size'] as num?)?.toInt(),
      hasMore: json['has_more'] == true || json['hasMore'] == true,
    );
  }
}
