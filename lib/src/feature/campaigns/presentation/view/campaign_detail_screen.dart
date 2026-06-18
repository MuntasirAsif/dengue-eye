import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/service/network/backend_error.dart';
import '../../../../../core/service/network/media_url_resolver.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/animations/screen_animations.dart';
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../../../widgets/dengue/dengue_button.dart';
import '../../../../widgets/dengue/dengue_card.dart';
import '../../../../widgets/dengue/section_label.dart';
import '../../data/model/campaign_models.dart';
import '../../domain/provider/campaigns_repository_provider.dart';

part 'part/campaign_detail_header.dart';
part 'part/campaign_detail_body.dart';
part 'part/campaign_detail_task.dart';
part 'part/campaign_detail_tasks_section.dart';
part 'part/campaign_detail_photo_upload.dart';
part 'part/campaign_detail_photo_preview.dart';
part 'part/campaign_detail_photos_section.dart';
part 'part/campaign_detail_suggested_actions.dart';
part 'part/campaign_detail_dialogs.dart';

class CampaignDetailScreen extends ConsumerStatefulWidget {
  const CampaignDetailScreen({super.key, this.campaignId});

  final String? campaignId;

  @override
  ConsumerState<CampaignDetailScreen> createState() =>
      _CampaignDetailScreenState();
}

class _CampaignDetailScreenState extends ConsumerState<CampaignDetailScreen> {
  bool _requesting = false;

  @override
  Widget build(BuildContext context) {
    final id = widget.campaignId;
    if (id == null) {
      return const _MissingId();
    }
    final detailAsync = ref.watch(_campaignDetailProvider(id));
    return Scaffold(
      body: detailAsync.when(
        data: (campaign) {
          if (campaign == null) return const _MissingId();
          return AnimatedSection(
            child: _Body(
              campaign: campaign,
              isRequesting: _requesting,
              onRequest: () async {
                final message = await _showJoinMessageDialogLocal(context);
                if (message == null) return;
                if (!mounted) return;
                setState(() => _requesting = true);
                try {
                  final repo = ref.read(campaignsRepositoryProvider);
                  final ok = await repo.requestJoin(campaign.id, message);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        ok ? 'Join request sent' : 'Could not request to join',
                      ),
                    ),
                  );
                  context.pop();
                } finally {
                  if (mounted) setState(() => _requesting = false);
                }
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text(
            'Could not load campaign: ${BackendError.fromException(e).message}',
            style: TextStyle(color: context.color.statusRed),
          ),
        ),
      ),
    );
  }
}

final _campaignDetailProvider = FutureProvider.family
    .autoDispose<CampaignModel?, String>((ref, id) async {
      final repo = ref.watch(campaignsRepositoryProvider);
      return repo.fetchDetail(id);
    });

final _campaignTasksProvider = FutureProvider.family
    .autoDispose<List<CampaignTask>, String>((ref, id) async {
      final repo = ref.watch(campaignsRepositoryProvider);
      return repo.fetchTasks(id);
    });

final _campaignPhotosProvider = FutureProvider.family
    .autoDispose<List<CampaignPhoto>, String>((ref, id) async {
      final repo = ref.watch(campaignsRepositoryProvider);
      return repo.fetchPhotos(id, limit: 30);
    });
