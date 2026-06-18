part of '../report_screen.dart';

class _StepProgress extends StatelessWidget {
  const _StepProgress({required this.imageOk, required this.gpsOk});
  final bool imageOk;
  final bool gpsOk;

  @override
  Widget build(BuildContext context) {
    final readyToSend = imageOk && gpsOk;
    return AnimatedSection(child: Row(
      children: [
        _Step(index: 1, label: 'Photo', done: imageOk),
        _Connector(active: imageOk),
        _Step(index: 2, label: 'Location', done: gpsOk),
        _Connector(active: gpsOk),
        _Step(index: 3, label: 'Send', done: readyToSend),
      ],
    ));
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.index, required this.label, required this.done});
  final int index;
  final String label;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final c = context.color;
    final bg = done ? c.primary : c.bgShell;
    final fg = done ? c.onPrimary : c.text.secondary;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 26.r,
          height: 26.r,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            border: Border.all(color: done ? c.primary : c.border),
          ),
          child: Center(
            child: done
                ? Icon(Icons.check, size: 14.r, color: fg)
                : Text('$index', style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700, color: fg)),
          ),
        ),
        4.verticalSpace,
        Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            color: done ? c.text.primary : c.text.tertiary,
            fontWeight: done ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _Connector extends StatelessWidget {
  const _Connector({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 2,
        margin: EdgeInsets.only(bottom: 14.h),
        color: active ? context.color.primary : context.color.borderSoft,
      ),
    );
  }
}
