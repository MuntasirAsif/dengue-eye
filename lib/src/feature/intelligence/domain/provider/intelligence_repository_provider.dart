import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/service/network/dio_client.dart';
import '../../../../../core/service/network/rest_client.dart';
import '../../data/repository/intelligence_repository.dart';

final intelligenceRepositoryProvider =
    Provider<IntelligenceRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return IntelligenceRepository(RestClient(dio));
});
