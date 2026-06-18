import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/service/network/dio_client.dart';
import '../../../../../core/service/network/rest_client.dart';
import '../../data/repository/report_repository.dart';

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return ReportRepository(RestClient(dio));
});
