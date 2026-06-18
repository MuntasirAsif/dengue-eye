import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/service/network/dio_client.dart';
import '../../../../../core/service/network/rest_client.dart';
import '../../data/repository/campaigns_repository.dart';

final campaignsRepositoryProvider = Provider<CampaignsRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return CampaignsRepository(RestClient(dio));
});
