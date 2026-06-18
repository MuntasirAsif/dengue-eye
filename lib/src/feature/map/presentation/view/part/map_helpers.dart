part of '../map_screen.dart';

Color _riskColor(BuildContext context, String? tier) {
  switch ((tier ?? '').toLowerCase()) {
    case 'critical':
      return context.color.critical;
    case 'high':
      return context.color.high;
    case 'moderate':
    case 'watch':
      return context.color.moderate;
    case 'low':
      return context.color.low;
    default:
      return context.color.info;
  }
}

WardFeature? _findFeature(WardLookup? lookup, String? wardName) {
  if (lookup == null || wardName == null) return null;
  final exact = lookup.findByWardNo(wardName);
  if (exact != null) return exact;
  final numeric = wardName.replaceAll(RegExp(r'[^0-9]'), '');
  for (final f in lookup.all) {
    if (f.wardNo.replaceAll(RegExp(r'[^0-9]'), '') == numeric) return f;
    if (f.wardName.replaceAll(RegExp(r'[^0-9]'), '') == numeric) return f;
  }
  return lookup.all.firstWhere(
    (f) =>
        f.wardName.toLowerCase() == wardName.toLowerCase() ||
        f.wardNo.toLowerCase() == wardName.toLowerCase(),
    orElse: () => lookup.all.first,
  );
}
