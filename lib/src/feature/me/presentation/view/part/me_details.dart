part of '../me_screen.dart';

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.user});
  final AuthUserModel user;

  @override
  Widget build(BuildContext context) {
    return DengueCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: context.color.text.tertiary,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            ],
          ),
          8.verticalSpace,
          if (user.bio != null && user.bio!.isNotEmpty) ...[
            Text(
              user.bio!,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.color.text.primary,
                height: 1.4,
              ),
            ),
            8.verticalSpace,
          ],
          Row(
            children: [
              Icon(Icons.home_outlined, size: 12.r, color: context.color.text.tertiary),
              6.horizontalSpace,
              Expanded(
                child: Text(
                  user.homeWardNo != null
                      ? 'Home ward: ${user.homeWardNo}'
                      : 'Home ward not set',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.color.text.secondary,
                  ),
                ),
              ),
            ],
          ),
          if (user.preferredWards.isNotEmpty) ...[
            6.verticalSpace,
            Wrap(
              spacing: 5.w,
              runSpacing: 5.h,
              children: [
                for (final w in user.preferredWards.take(8))
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      color: context.color.bgPanelSoft,
                      borderRadius: BorderRadius.circular(5.r),
                      border: Border.all(color: context.color.borderSoft),
                    ),
                    child: Text(
                      w,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: context.color.text.secondary,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          if (user.publicProfileEnabled != null) ...[
            8.verticalSpace,
            Row(
              children: [
                Icon(
                  user.publicProfileEnabled == true
                      ? Icons.public
                      : Icons.lock_outline,
                  size: 12.r,
                  color: context.color.text.tertiary,
                ),
                6.horizontalSpace,
                Text(
                  user.publicProfileEnabled == true
                      ? 'Public profile'
                      : 'Private profile',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.color.text.secondary,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ScoreRing extends StatelessWidget {
  const _ScoreRing({required this.progress, required this.score});
  final double progress;
  final int score;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56.r,
      height: 56.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(56.r, 56.r),
            painter: _ScoreRingPainter(
              progress: progress,
              color: context.color.primary,
            ),
          ),
          Text(
            score.toString(),
            style: TextStyle(
              fontFamily: 'JetBrains Mono',
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: context.color.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreRingPainter extends CustomPainter {
  _ScoreRingPainter({required this.progress, required this.color});
  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    final rect = Rect.fromLTWH(5, 5, size.width - 10, size.height - 10);
    canvas.drawOval(rect, paint);
    paint.color = color;
    paint.strokeCap = StrokeCap.round;
    canvas.drawArc(rect, -1.5708, 6.2832 * progress, false, paint);
  }

  @override
  bool shouldRepaint(covariant _ScoreRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
