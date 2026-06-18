part of '../campaigns_screen.dart';

class _PublicShimmer extends StatelessWidget {
  const _PublicShimmer();
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
        itemCount: 5,
        itemBuilder: (_, _) => Padding(
          padding: EdgeInsets.only(bottom: 10.h),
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
                          Text('Campaign title here',
                              style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600)),
                          4.verticalSpace,
                          Text('Ward 00 . priority 0.00'),
                        ],
                      ),
                    ),
                    Text('Watch'),
                  ],
                ),
                6.verticalSpace,
                Text('Description text that wraps multiple lines for skeleton loading effect'),
                8.verticalSpace,
                Text('Join campaign'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PublicErrorView extends StatelessWidget {
  const _PublicErrorView({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Could not load campaigns: $message',
            textAlign: TextAlign.center,
            style:
                TextStyle(fontSize: 12.sp, color: context.color.statusRed),
          ),
          10.verticalSpace,
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.inbox_outlined,
              color: context.color.text.tertiary,
              size: 36.r,
            ),
            10.verticalSpace,
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.color.text.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadMoreSentinel extends StatelessWidget {
  const _LoadMoreSentinel();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Center(
        child: SizedBox(
          width: 18.r,
          height: 18.r,
          child: const CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}
