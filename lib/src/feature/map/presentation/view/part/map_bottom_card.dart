part of '../map_screen.dart';

class _MapBottomCard extends StatelessWidget {
  const _MapBottomCard({
    super.key,
    required this.child,
    required this.onClose,
  });

  final Widget child;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.20),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          decoration: BoxDecoration(
            color: context.color.bgShell.withValues(alpha: 0.96),
            border: Border.all(color: context.color.borderSoft),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: Center(
                  child: Container(
                    width: 28.w,
                    height: 3.h,
                    decoration: BoxDecoration(
                      color: context.color.text.tertiary.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(12.r, 8.h, 8.r, 8.h),
                child: child,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
