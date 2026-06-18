part of '../my_reports_screen.dart';

const List<String> _statusOptions = ['all', 'completed', 'rejected', 'failed'];
const List<String> _riskOptions = [
  'all',
  'critical',
  'high',
  'moderate',
  'low',
];

Widget _header(BuildContext context, int count, VoidCallback onRefresh) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
    decoration: BoxDecoration(
      color: context.color.scaffoldBackground.withValues(alpha: 0.96),
      border: Border(bottom: BorderSide(color: context.color.borderSoft)),
    ),
    child: Row(
      children: [
        IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back, color: context.color.text.primary),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My reports',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: context.color.text.primary,
                ),
              ),
              Text(
                '$count report${count == 1 ? '' : 's'}',
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.color.text.secondary,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onRefresh,
          icon: Icon(Icons.refresh, color: context.color.text.primary),
        ),
      ],
    ),
  );
}

Widget _filters(
  BuildContext context,
  WidgetRef ref,
  _MyReportsNotifier notifier,
  MyReportsState state,
) {
  return Padding(
    padding: EdgeInsets.fromLTRB(14.w, 10.h, 14.w, 6.h),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Filters',
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: context.color.text.tertiary,
                letterSpacing: 0.6,
              ),
            ),
            const Spacer(),
            if (state.hasActiveFilter)
              GestureDetector(
                onTap: notifier.resetFilters,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.close,
                      size: 11.r,
                      color: context.color.primary,
                    ),
                    4.horizontalSpace,
                    Text(
                      'Reset',
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: context.color.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        6.verticalSpace,
        _FilterRow(
          label: 'STATUS',
          chips: [
            for (final v in _statusOptions)
              _FilterChip(
                label: v,
                active: v == 'all'
                    ? state.status == null
                    : state.status == v,
                onTap: () => notifier.setFilter(
                  status: v == 'all' ? null : v,
                  riskTier: state.riskTier,
                ),
              ),
          ],
        ),
        6.verticalSpace,
        _FilterRow(
          label: 'RISK',
          chips: [
            for (final v in _riskOptions)
              _FilterChip(
                label: v,
                active: v == 'all'
                    ? state.riskTier == null
                    : state.riskTier == v,
                onTap: () => notifier.setFilter(
                  status: state.status,
                  riskTier: v == 'all' ? null : v,
                ),
              ),
          ],
        ),
      ],
    ),
  );
}
