part of '../map_screen.dart';

class _MapLayerToggle extends StatelessWidget {
  const _MapLayerToggle({
    required this.showReports,
    required this.showClusters,
    required this.showForecast,
    required this.showWards,
    required this.onToggle,
  });

  final bool showReports;
  final bool showClusters;
  final bool showForecast;
  final bool showWards;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return AnimatedCard(
      child: Container(
        decoration: BoxDecoration(
          color: context.color.bgShell.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: context.color.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _layerButton(
              context,
              icon: Icons.location_on_outlined,
              active: showReports,
              onTap: () => onToggle('reports'),
            ),
            Divider(color: context.color.borderSoft, height: 1),
            _layerButton(
              context,
              icon: Icons.scatter_plot,
              active: showClusters,
              onTap: () => onToggle('clusters'),
            ),
            Divider(color: context.color.borderSoft, height: 1),
            _layerButton(
              context,
              icon: Icons.thermostat,
              active: showForecast,
              onTap: () => onToggle('forecast'),
            ),
            Divider(color: context.color.borderSoft, height: 1),
            _layerButton(
              context,
              icon: Icons.grid_on,
              active: showWards,
              onTap: () => onToggle('wards'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _layerButton(
    BuildContext context, {
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.r),
        child: Icon(
          icon,
          size: 18.r,
          color: active ? context.color.primary : context.color.text.tertiary,
        ),
      ),
    );
  }
}

class _RecenterButton extends StatelessWidget {
  const _RecenterButton({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      child: Container(
        decoration: BoxDecoration(
          color: context.color.bgShell.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: context.color.border),
        ),
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(Icons.my_location, color: context.color.primary, size: 20.r),
        ),
      ),
    );
  }
}
