part of '../campaign_detail_screen.dart';

class _TaskRow extends StatelessWidget {
  const _TaskRow({required this.task, this.onComplete});
  final CampaignTask task;
  final VoidCallback? onComplete;
  @override
  Widget build(BuildContext context) {
    final done = task.status.toLowerCase() == 'completed';
    return Row(
      children: [
        IconButton(
          onPressed: done ? null : onComplete,
          icon: Icon(
            done ? Icons.check_circle : Icons.radio_button_unchecked,
            color: done ? context.color.primary : context.color.text.tertiary,
            size: 22.r,
          ),
          visualDensity: VisualDensity.compact,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task.title ?? 'Task',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: done
                      ? context.color.text.tertiary
                      : context.color.text.primary,
                  decoration: done ? TextDecoration.lineThrough : null,
                ),
              ),
              if (task.assigneeName != null)
                Text(
                  task.assigneeName!,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: context.color.text.tertiary,
                  ),
                ),
            ],
          ),
        ),
        DengueBadge(
          label: task.status,
          type: done ? BadgeType.low : BadgeType.watch,
        ),
      ],
    );
  }
}

Future<void> _completeTask(
  BuildContext context,
  WidgetRef ref,
  String campaignId,
  String taskId,
) async {
  final repo = ref.read(campaignsRepositoryProvider);
  final ok = await repo.completeTask(campaignId, taskId);
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(ok ? 'Task completed' : 'Could not complete task')),
  );
  if (ok) {
    ref.invalidate(_campaignTasksProvider(campaignId));
  }
}

Future<void> _showAddTaskDialog(
  BuildContext context,
  WidgetRef ref,
  String campaignId,
) async {
  final title = TextEditingController();
  final description = TextEditingController();
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: context.color.bgShell,
      title: Text(
        'Add a task',
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
          color: context.color.text.primary,
        ),
      ),
      content: SizedBox(
        width: 320.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: title,
              autofocus: true,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.color.text.primary,
              ),
              decoration: InputDecoration(
                labelText: 'Title',
                filled: true,
                fillColor: context.color.bgPanelSoft,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
            8.verticalSpace,
            TextField(
              controller: description,
              maxLines: 3,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.color.text.primary,
              ),
              decoration: InputDecoration(
                labelText: 'Description (optional)',
                filled: true,
                fillColor: context.color.bgPanelSoft,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () async {
            if (title.text.trim().isEmpty) return;
            final repo = ref.read(campaignsRepositoryProvider);
            final created = await repo.createTask(campaignId, {
              'title': title.text.trim(),
              if (description.text.trim().isNotEmpty)
                'description': description.text.trim(),
              'status': 'pending',
            });
            if (ctx.mounted) Navigator.pop(ctx, created != null);
          },
          child: const Text('Add'),
        ),
      ],
    ),
  );
  title.dispose();
  description.dispose();
  if (result == true) {
    ref.invalidate(_campaignTasksProvider(campaignId));
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Task added')));
    }
  }
}
