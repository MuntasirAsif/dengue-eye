part of '../feed_screen.dart';

Widget _buildHeader(BuildContext context) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 24.h),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [context.color.primary, context.color.secondary],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(24.r),
        bottomRight: Radius.circular(24.r),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                42.verticalSpace,
                Text(
                  'Dengue Eye',
                  style: GoogleFonts.poppins(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
                4.verticalSpace,
                Text(
                  'Stay informed, stay safe',
                  style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                _buildIconBadge(Icons.notifications_outlined, onTap: () {}),
                12.horizontalSpace,
                CircleAvatar(
                  radius: 18.r,
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  child: Icon(Icons.person, color: Colors.white, size: 18.r),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.1);
}

Widget _buildSearchBar(BuildContext context, {required TextEditingController searchController}) {
  return Row(
    children: [
      Expanded(
        child: Container(
          height: 44.h,
          decoration: BoxDecoration(
            color: context.color.textFieldFillColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: context.color.border.withValues(alpha: 0.3),
            ),
          ),
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: 'Search location...',
              hintStyle: context.textStyle.bodySmall.copyWith(
                color: context.color.icon,
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: context.color.icon,
                size: 20.r,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10.h),
            ),
            style: context.textStyle.bodyMedium,
          ),
        ),
      ),
      10.horizontalSpace,
      _buildActionButton(
        Icons.tune_rounded,
        color: context.color.primary,
        onTap: () {},
      ),
      8.horizontalSpace,
      _buildActionButton(
        Icons.camera_alt_rounded,
        color: context.color.secondary,
        onTap: () {},
      ),
    ],
  ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideY(begin: 0.1);
}

Widget _buildActionButton(
  IconData icon, {
  required Color color,
  VoidCallback? onTap,
}) {
  return Material(
    color: color.withValues(alpha: 0.1),
    borderRadius: BorderRadius.circular(12.r),
    child: InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: onTap,
      child: Container(
        height: 44.h,
        width: 44.h,
        alignment: Alignment.center,
        child: Icon(icon, color: color, size: 22.r),
      ),
    ),
  );
}

Widget _buildIconBadge(IconData icon, {VoidCallback? onTap}) {
  return Material(
    color: Colors.white.withValues(alpha: 0.2),
    borderRadius: BorderRadius.circular(12.r),
    child: InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: onTap,
      child: Container(
        height: 36.h,
        width: 36.h,
        alignment: Alignment.center,
        child: Icon(icon, color: Colors.white, size: 20.r),
      ),
    ),
  );
}

Widget _buildRiskOverview(BuildContext context) {
  final stats = [
    ('High Risk', '4 zones', context.color.error, Icons.dangerous),
    ('Moderate', '3 zones', context.color.warning, Icons.warning_amber_rounded),
    ('Low Risk', '2 zones', context.color.success, Icons.check_circle_outline),
    ('Total Cases', '65', context.color.primary, Icons.monitor_heart_outlined),
  ];

  return Row(
    children: stats
        .map(
          (s) => Expanded(
            child: RiskCard(
              label: s.$1,
              value: s.$2,
              color: s.$3,
              icon: s.$4,
            ),
          ),
        )
        .toList(),
  ).animate().fadeIn(duration: 400.ms, delay: 200.ms);
}
