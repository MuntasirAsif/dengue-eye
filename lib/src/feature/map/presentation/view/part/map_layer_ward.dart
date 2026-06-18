part of '../map_screen.dart';

class _WardLayerWidget extends StatelessWidget {
  const _WardLayerWidget({
    required this.wardLookupAsync,
    required this.selectedWard,
  });

  final AsyncValue<WardLookup> wardLookupAsync;
  final WardFeature? selectedWard;

  @override
  Widget build(BuildContext context) {
    final lookup = wardLookupAsync.maybeWhen(
      data: (l) => l,
      orElse: () => null,
    );
    if (lookup == null) {
      return const PolygonLayer(polygons: <Polygon<Object>>[]);
    }
    String labelOf(WardFeature f) {
      final n = f.wardNo.replaceAll(RegExp(r'[^0-9]'), '');
      return n.isNotEmpty ? 'W.N : $n' : f.wardNo;
    }

    final polys = lookup.all.map((f) {
      final isSelected = f == selectedWard;
      return Polygon(
        points: f.polygon,
        color: isSelected
            ? context.color.primary.withValues(alpha: 0.3)
            : const Color(0x0F000000),
        borderColor: isSelected
            ? context.color.primary
            : const Color(0xB0666666),
        borderStrokeWidth: isSelected ? 3 : 1.5,
        label: labelOf(f),
        labelStyle: TextStyle(
          fontSize: isSelected ? 13.sp : 10.sp,
          fontWeight: FontWeight.w600,
          color: isSelected ? context.color.primary : const Color(0xCC666666),
        ),
      );
    }).toList();
    return PolygonLayer(polygons: polys);
  }
}
