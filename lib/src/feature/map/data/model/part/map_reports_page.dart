part of '../map_models.dart';

class MapReportsPage {
  final int total;
  final int limit;
  final int offset;
  final List<MapReportItem> items;

  const MapReportsPage({
    this.total = 0,
    this.limit = 100,
    this.offset = 0,
    this.items = const [],
  });

  factory MapReportsPage.fromJson(Map<String, dynamic> json) {
    final raw = (json['items'] as List<dynamic>?) ?? const <dynamic>[];
    return MapReportsPage(
      total: (json['total'] as num?)?.toInt() ?? raw.length,
      limit: (json['limit'] as num?)?.toInt() ?? 100,
      offset: (json['offset'] as num?)?.toInt() ?? 0,
      items: raw
          .whereType<Map<String, dynamic>>()
          .map(MapReportItem.fromJson)
          .toList(),
    );
  }
}
