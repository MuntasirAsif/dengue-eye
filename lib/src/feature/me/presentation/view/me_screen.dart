import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/network/backend_error.dart';
import '../../../../../core/service/network/media_url_resolver.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/dengue/activity_item.dart' as dengue_widgets;
import '../../../../widgets/dengue/dengue_badge.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../widgets/dengue/dengue_card.dart';
import '../../../../widgets/dengue/section_label.dart';
import '../../../../widgets/dengue/stats_widget.dart';
import '../../../authentication/data/model/auth_user_model.dart';
import '../../../authentication/presentation/view_model/login_view_model.dart';
import '../../../campaigns/data/model/campaign_models.dart';
import '../../../reports/data/model/report_models.dart';
import '../../../reports/domain/provider/report_repository_provider.dart';
import '../../data/model/me_models.dart';
import '../../domain/provider/me_repository_provider.dart';
import '../../../campaigns/presentation/view/campaigns_screen.dart'
    show myCampaignsBundleProvider;

part 'part/me_loading.dart';
part 'part/me_views.dart';
part 'part/me_providers.dart';
part 'part/me_body.dart';
part 'part/me_profile.dart';
part 'part/me_details.dart';
part 'part/me_stats.dart';

final avatarUploadingProvider = StateProvider<bool>((ref) => false);

class MeScreen extends ConsumerStatefulWidget {
  const MeScreen({super.key});

  @override
  ConsumerState<MeScreen> createState() => _MeScreenState();
}

class _MeScreenState extends ConsumerState<MeScreen> {
  int _avatarVersion = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(authNotifierProvider.notifier).restoreSession();
    });
  }

  Future<void> _pickAndUploadAvatar() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 600,
      imageQuality: 80,
    );
    if (picked == null) return;
    ref.read(avatarUploadingProvider.notifier).state = true;
    try {
      final repo = ref.read(meRepositoryProvider);
      final response = await repo.uploadAvatar(File(picked.path));
      if (!mounted) return;
      if (response != null) {
        await ref.read(authNotifierProvider.notifier).restoreSession();
        if (!mounted) return;
        setState(() => _avatarVersion++);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Avatar updated')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Avatar upload failed')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Avatar upload failed: ${BackendError.fromException(e).message}',
          ),
        ),
      );
    } finally {
      if (mounted) ref.read(avatarUploadingProvider.notifier).state = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(_contributionsProvider);
            ref.invalidate(_activityProvider);
            ref.invalidate(_myReportsProvider);
            ref.invalidate(_myCampaignsCountProvider);
            await ref.read(authNotifierProvider.notifier).restoreSession();
          },
          child: _MeBody(
            avatarVersion: _avatarVersion,
            onAvatarTap: () => _pickAndUploadAvatar(),
            onSignOut: () async {
              await ref.read(authNotifierProvider.notifier).logout();
              if (!context.mounted) return;
              context.go(RouteConst.login);
            },
          ),
        ),
      ),
    );
  }
}
