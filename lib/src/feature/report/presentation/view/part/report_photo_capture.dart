part of '../report_screen.dart';

class _PhotoCaptureArea extends StatelessWidget {
  const _PhotoCaptureArea({required this.image, required this.onPickTap});
  final File? image;
  final VoidCallback onPickTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedCard(child: GestureDetector(
      onTap: onPickTap,
      child: Container(
        height: 240.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF05090D),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: image != null ? context.color.accentBorder : context.color.borderSoft,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: image != null ? _capturedView() : _emptyView(context),
      ),
    ));
  }

  Widget _capturedView() {
    return Stack(
      children: [
        Positioned.fill(child: Image.file(image!, fit: BoxFit.cover)),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Colors.black.withValues(alpha: 0.55)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        Positioned(
          top: 10.h,
          left: 10.w,
          child: DengueBadge(label: 'Photo ready', icon: Icons.check, type: BadgeType.low),
        ),
        Positioned(
          right: 10.w,
          bottom: 10.h,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.swap_horiz, color: Colors.white, size: 14.r),
                6.horizontalSpace,
                Text(
                  'Tap to retake',
                  style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _emptyView(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72.r,
              height: 72.r,
              decoration: BoxDecoration(
                color: context.color.accentSoft,
                shape: BoxShape.circle,
                border: Border.all(color: context.color.accentBorder),
              ),
              child: Icon(Icons.add_a_photo_outlined, size: 32.r, color: context.color.primary),
            ),
            12.verticalSpace,
            Text(
              'Add a photo of the site',
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600, color: context.color.text.primary),
            ),
            6.verticalSpace,
            Text(
              'Standing water, an open drain, a flower pot, a discarded container — anything that could hold water.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary, height: 1.4),
            ),
            14.verticalSpace,
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              alignment: WrapAlignment.center,
              children: const [_TipChip('Camera'), _TipChip('Gallery')],
            ),
          ],
        ),
      ),
    );
  }
}
