part of '../campaign_detail_screen.dart';

class _TasksSection extends ConsumerWidget {
  const _TasksSection({
    required this.tasks,
    required this.campaignId,
  });

  final List<CampaignTask> tasks;
  final String campaignId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedCard(
      child: AnimatedSection(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionLabel(
              'tasks (${tasks.length})',
            ),
            Row(
              children: [
                Expanded(
                  child: MiniButton(
                    label: 'Add task',
                    icon: Icons.add_task,
                    onPressed: () =>
                        _showAddTaskDialog(context, ref, campaignId),
                  ),
                ),
              ],
            ),
            8.verticalSpace,
            if (tasks.isEmpty)
              DengueCard(
                child: Row(
                  children: [
                    Icon(
                      Icons.task_alt,
                      color: context.color.text.tertiary,
                      size: 16.r,
                    ),
                    8.horizontalSpace,
                    Expanded(
                      child: Text(
                        'No tasks yet.',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.color.text.secondary,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              DengueCard(
                child: Column(
                  children: [
                    for (var i = 0; i < tasks.length; i++) ...[
                      _TaskRow(
                        task: tasks[i],
                        onComplete: () => _completeTask(
                          context,
                          ref,
                          campaignId,
                          tasks[i].id,
                        ),
                      ),
                      if (i < tasks.length - 1)
                        Divider(
                          color: context.color.borderSoft,
                          height: 18,
                        ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
