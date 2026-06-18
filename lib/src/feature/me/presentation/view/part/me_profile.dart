part of '../me_screen.dart';

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.user,
    required this.avatarUrl,
    required this.initials,
    required this.displayName,
    required this.email,
    required this.uploading,
    required this.onAvatarTap,
    required this.score,
  });

  final AuthUserModel? user;
  final String? avatarUrl;
  final String initials;
  final String displayName;
  final String email;
  final bool uploading;
  final VoidCallback? onAvatarTap;
  final int score;

  @override
  Widget build(BuildContext context) {
    final progress = (score / 200.0).clamp(0.0, 1.0);
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 14.h),
      decoration: BoxDecoration(
        color: context.color.bgShell,
        border: Border(bottom: BorderSide(color: context.color.borderSoft)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onAvatarTap,
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  width: 64.r,
                  height: 64.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.color.accentSoft,
                    border: Border.all(
                      color: context.color.accentBorder,
                      width: 2,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: avatarUrl != null
                      ? CachedNetworkImage(
                          imageUrl: avatarUrl!,
                          fit: BoxFit.cover,
                          errorWidget: (_, _, _) => Center(
                            child: Text(
                              initials,
                              style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w700,
                                color: context.color.primary,
                              ),
                            ),
                          ),
                        )
                      : Center(
                          child: Text(
                            initials,
                            style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              color: context.color.primary,
                            ),
                          ),
                        ),
                ),
                if (uploading)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.4),
                      ),
                      alignment: Alignment.center,
                      child: SizedBox(
                        width: 16.r,
                        height: 16.r,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    padding: EdgeInsets.all(3.r),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.color.primary,
                      border: Border.all(
                        color: context.color.bgShell,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.camera_alt,
                      color: context.color.onPrimary,
                      size: 10.r,
                    ),
                  ),
              ],
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: context.color.text.primary,
                  ),
                ),
                Text(
                  email,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.color.text.secondary,
                  ),
                ),
                6.verticalSpace,
                DengueBadge(
                  label: user?.operationalRoleLabel ?? user?.role ?? 'field reporter',
                  type: BadgeType.info,
                ),
              ],
            ),
          ),
          _ScoreRing(progress: progress, score: score),
        ],
      ),
    );
  }
}
