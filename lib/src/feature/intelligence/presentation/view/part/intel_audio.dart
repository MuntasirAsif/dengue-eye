part of '../intelligence_screen.dart';

class _AudioRow extends StatelessWidget {
  const _AudioRow({
    required this.label,
    required this.isPlaying,
    required this.onPlay,
    this.showScrubber = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.onSeek,
    required this.lang,
  });

  final String label;
  final bool isPlaying;
  final VoidCallback? onPlay;
  final bool showScrubber;
  final Duration position;
  final Duration duration;
  final ValueChanged<Duration>? onSeek;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final maxMs = duration.inMilliseconds.toDouble();
    final posMs = position.inMilliseconds
        .toDouble()
        .clamp(0.0, maxMs == 0 ? 1.0 : maxMs);
    return AnimatedSection(
      child: Container(
        padding: EdgeInsets.all(9.r),
        decoration: BoxDecoration(
          color: context.color.bgPanelSoft,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: context.color.borderSoft),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: onPlay,
                  child: Container(
                    width: 34.r,
                    height: 34.r,
                    decoration: BoxDecoration(
                      color: onPlay == null
                          ? context.color.text.tertiary
                          : context.color.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      color: context.color.onPrimary,
                      size: 18.r,
                    ),
                  ),
                ),
                9.horizontalSpace,
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: context.color.text.primary,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: context.color.accentSoft,
                    borderRadius: BorderRadius.circular(5.r),
                    border: Border.all(color: context.color.accentBorder),
                  ),
                  child: Text(
                    lang,
                    style: TextStyle(fontSize: 9.sp, color: context.color.primary, height: 1),
                  ),
                ),
              ],
            ),
            if (showScrubber) ...[
              4.verticalSpace,
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 3,
                  thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6.r),
                  overlayShape: RoundSliderOverlayShape(overlayRadius: 10.r),
                  activeTrackColor: context.color.primary,
                  inactiveTrackColor: context.color.borderSoft,
                  thumbColor: context.color.primary,
                ),
                child: Slider(
                  min: 0,
                  max: maxMs == 0 ? 1 : maxMs,
                  value: posMs,
                  onChanged: maxMs == 0
                      ? null
                      : (v) => onSeek?.call(Duration(milliseconds: v.round())),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _fmt(position),
                      style: TextStyle(
                        fontSize: 9.sp,
                        color: context.color.text.tertiary,
                        fontFamily: 'JetBrains Mono',
                      ),
                    ),
                    Text(
                      _fmt(duration),
                      style: TextStyle(
                        fontSize: 9.sp,
                        color: context.color.text.tertiary,
                        fontFamily: 'JetBrains Mono',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
