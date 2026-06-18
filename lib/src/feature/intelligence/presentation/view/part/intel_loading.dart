part of '../intelligence_screen.dart';

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: DengueCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Operational analysis',
                            style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600)),
                        4.verticalSpace,
                        Text('Summary text that wraps multiple lines for skeletonization'),
                      ],
                    ),
                  ),
                  Text('Watch'),
                ],
              ),
              9.verticalSpace,
              Text('Operational summary . EN'),
              9.verticalSpace,
              Text('Operational summary . BN'),
              9.verticalSpace,
              Row(
                children: [
                  Expanded(child: Text('00 affected wards')),
                  8.horizontalSpace,
                  Expanded(child: Text('Ward 00 top hotspot')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return DengueCard(
      child: Row(
        children: [
          Icon(Icons.inbox_outlined, color: context.color.text.tertiary, size: 18.r),
          8.horizontalSpace,
          Expanded(
            child: Text(
              message,
              style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return DengueCard(
      borderColor: context.color.statusRed.withValues(alpha: 0.4),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: context.color.statusRed, size: 18.r),
          8.horizontalSpace,
          Expanded(
            child: Text(
              message,
              style: TextStyle(fontSize: 11.sp, color: context.color.statusRed),
            ),
          ),
        ],
      ),
    );
  }
}
