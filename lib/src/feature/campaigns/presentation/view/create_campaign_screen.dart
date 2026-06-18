import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/service/network/backend_error.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/animations/screen_animations.dart';
import '../../../../widgets/dengue/dengue_button.dart';
import '../../../../widgets/dengue/dengue_card.dart';
import '../../domain/provider/campaigns_repository_provider.dart';

part 'part/create_campaign_form_widgets.dart';

class CreateCampaignScreen extends ConsumerStatefulWidget {
  const CreateCampaignScreen({super.key});

  @override
  ConsumerState<CreateCampaignScreen> createState() => _CreateCampaignScreenState();
}

class _CreateCampaignScreenState extends ConsumerState<CreateCampaignScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _objective = TextEditingController();
  final _ward = TextEditingController();
  final _location = TextEditingController();
  final _latitude = TextEditingController();
  final _longitude = TextEditingController();
  DateTime? _startsAt;
  DateTime? _endsAt;
  String _status = 'active';
  String _visibility = 'public';
  String _source = 'manual';
  bool _submitting = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _objective.dispose();
    _ward.dispose();
    _location.dispose();
    _latitude.dispose();
    _longitude.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isStart}) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: now.subtract(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 365)),
      initialDate: now,
    );
    if (picked != null) {
      setState(() {
        if (isStart) { _startsAt = picked; } else { _endsAt = picked; }
      });
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    try {
      final repo = ref.read(campaignsRepositoryProvider);
      final body = <String, dynamic>{
        'title': _title.text.trim(),
        'description': _description.text.trim(),
        'objective': _objective.text.trim(),
        'ward_no': _ward.text.trim(),
        'ward_name': _ward.text.trim(),
        'display_location': _location.text.trim(),
        'status': _status,
        'visibility': _visibility,
        'source': _source,
        if (_latitude.text.trim().isNotEmpty) 'latitude': double.tryParse(_latitude.text.trim()),
        if (_longitude.text.trim().isNotEmpty) 'longitude': double.tryParse(_longitude.text.trim()),
        if (_startsAt != null) 'starts_at': _startsAt!.toUtc().toIso8601String(),
        if (_endsAt != null) 'ends_at': _endsAt!.toUtc().toIso8601String(),
      };
      final created = await repo.createCampaign(body);
      if (!mounted) return;
      if (created != null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Campaign created')));
        context.pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not create campaign')));
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(BackendError.fromException(e).message)));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create campaign'), backgroundColor: context.color.scaffoldBackground),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          children: [
            AnimatedSection(delay: 0, child: _buildField(context, _title, label: 'Title', hint: 'e.g. Kafrul Drain Cleanup', required: true)),
            AnimatedSection(delay: 40, child: _buildField(context, _description, label: 'Description', hint: 'Why is this campaign needed?', maxLines: 3, required: true)),
            AnimatedSection(delay: 80, child: _buildField(context, _objective, label: 'Objective', hint: 'Outcome to achieve')),
            AnimatedSection(delay: 120, child: _buildField(context, _ward, label: 'Ward', hint: 'e.g. Ward No-16')),
            AnimatedSection(delay: 160, child: _buildField(context, _location, label: 'Display location', hint: 'e.g. Kafrul and North Kafrul')),
            AnimatedSection(
              delay: 200,
              child: Row(
                children: [
                  Expanded(child: _buildField(context, _latitude, label: 'Latitude', hint: 'e.g. 23.7806', keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true))),
                  10.horizontalSpace,
                  Expanded(child: _buildField(context, _longitude, label: 'Longitude', hint: 'e.g. 90.4074', keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true))),
                ],
              ),
            ),
            const SizedBox(height: 12),
            AnimatedSection(delay: 240, child: _buildDateRow(context, 'Starts at', _startsAt, () => _pickDate(isStart: true))),
            const SizedBox(height: 8),
            AnimatedSection(delay: 280, child: _buildDateRow(context, 'Ends at', _endsAt, () => _pickDate(isStart: false))),
            const SizedBox(height: 16),
            AnimatedSection(delay: 320, child: _buildDropdownRow(context, label: 'Status', value: _status, options: const ['draft', 'active', 'completed', 'cancelled', 'archived'], onChanged: (v) => setState(() => _status = v))),
            const SizedBox(height: 8),
            AnimatedSection(delay: 360, child: _buildDropdownRow(context, label: 'Visibility', value: _visibility, options: const ['public', 'private'], onChanged: (v) => setState(() => _visibility = v))),
            const SizedBox(height: 8),
            AnimatedSection(delay: 400, child: _buildDropdownRow(context, label: 'Source', value: _source, options: const ['manual', 'ai_suggestion'], onChanged: (v) => setState(() => _source = v))),
            const SizedBox(height: 24),
            AnimatedSection(delay: 440, child: PrimaryButton(label: _submitting ? 'Creating…' : 'Create campaign', icon: Icons.check, onPressed: _submitting ? null : _submit)),
            const SizedBox(height: 12),
            AnimatedSection(delay: 480, child: SecondaryButton(label: 'Cancel', icon: Icons.close, onPressed: () => context.pop())),
          ],
        ),
      ),
    );
  }
}
