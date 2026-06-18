part of '../analysis_screen.dart';

class _VerdictHero extends StatelessWidget {
  const _VerdictHero({
    required this.imageUrl,
    required this.verdict,
    required this.riskType,
    required this.riskLabel,
    required this.validationStatus,
    required this.siteType,
  });

  final String? imageUrl;
  final _VerdictCopy verdict;
  final BadgeType riskType;
  final String riskLabel;
  final String? validationStatus;
  final String? siteType;

  @override
  Widget build(BuildContext context) {
    return AnimatedCard(
      child: Container(
      decoration: BoxDecoration(
        color: context.color.bgShell,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.color.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 24.r,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 160.h,
            color: const Color(0xFF0D1A14),
            child: Stack(
              children: [
                Positioned.fill(
                  child: imageUrl != null
                      ? CachedNetworkImage(
                          imageUrl: imageUrl!,
                          fit: BoxFit.cover,
                          errorWidget: (_, _, _) => Center(
                            child: Icon(
                              Icons.broken_image_outlined,
                              color: Colors.white.withValues(alpha: 0.4),
                            ),
                          ),
                          placeholder: (_, _) => Center(
                            child: SizedBox(
                              width: 22.r,
                              height: 22.r,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            ),
                          ),
                        )
                      : Center(
                          child: Text(
                            siteType ?? 'site',
                            style: TextStyle(
                              fontFamily: 'JetBrains Mono',
                              fontSize: 10.sp,
                              color: Colors.white.withValues(alpha: 0.52),
                            ),
                          ),
                        ),
                ),
                Positioned(
                  top: 10.h,
                  left: 10.w,
                  child: DengueBadge(
                    label: validationStatus == 'rejected'
                        ? 'rejected'
                        : 'accepted',
                    type: validationStatus == 'rejected'
                        ? BadgeType.critical
                        : BadgeType.accent,
                  ),
                ),
                Positioned(
                  top: 10.h,
                  right: 10.w,
                  child: DengueBadge(
                    label: riskLabel,
                    type: riskType,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(14.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  verdict.headline,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: context.color.text.primary,
                    height: 1.25,
                  ),
                ),
                6.verticalSpace,
                Text(
                  verdict.summary,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.color.text.secondary,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }
}
