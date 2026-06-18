part of '../me_screen.dart';

class _StatsShimmer extends StatelessWidget {
  const _StatsShimmer();
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: DengueCard(
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(12, (_) => SizedBox(
            width: (MediaQuery.of(context).size.width - 58) / 3,
            child: Column(
              children: [
                Text('000'),
                4.verticalSpace,
                Text('Metric label'),
              ],
            ),
          )),
        ),
      ),
    );
  }
}

class _ActivityShimmer extends StatelessWidget {
  const _ActivityShimmer();
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Column(
        children: List.generate(6, (_) => Padding(
          padding: EdgeInsets.symmetric(vertical: 6.h),
          child: ListTile(
            leading: CircleAvatar(child: Icon(Icons.circle)),
            title: Text('Activity title placeholder'),
            subtitle: Text('2 hours ago'),
          ),
        )),
      ),
    );
  }
}
