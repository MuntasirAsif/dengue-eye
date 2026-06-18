part of '../campaign_detail_screen.dart';

class _MissingId extends StatelessWidget {
  const _MissingId();
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Missing campaign id')));
  }
}

class _LoadingBlock extends StatelessWidget {
  const _LoadingBlock();
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}
