import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/service/network/dio_client.dart';
import '../../../../../core/service/network/rest_client.dart';
import '../../data/repository/me_repository.dart';

final meRepositoryProvider = Provider<MeRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return MeRepository(RestClient(dio));
});
