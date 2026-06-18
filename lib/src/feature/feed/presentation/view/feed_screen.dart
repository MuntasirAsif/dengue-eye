import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../core/static/theme/theme.dart';
import '../widget/risk_card.dart';
import '../widget/update_card.dart';

part 'part/feed_builders.dart';
part 'part/feed_data.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(context),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              16.verticalSpace,
              _buildSearchBar(context, searchController: _searchController),
              16.verticalSpace,
              _buildRiskOverview(context),
              20.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Recent Updates', style: context.textStyle.headingSmall),
                  Text(
                    'See all',
                    style: context.textStyle.labelSmall.copyWith(
                      color: context.color.primary,
                    ),
                  ),
                ],
              ),
              12.verticalSpace,
              ..._locations.map(
                (loc) => Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: UpdateCard(location: loc),
                ),
              ),
              20.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }
}
