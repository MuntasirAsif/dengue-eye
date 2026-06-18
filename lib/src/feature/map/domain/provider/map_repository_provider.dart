import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/service/network/dio_client.dart';
import '../../../../../core/service/network/rest_client.dart';
import '../../data/repository/map_repository.dart';

final mapRepositoryProvider = Provider<MapRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return MapRepository(RestClient(dio));
});
