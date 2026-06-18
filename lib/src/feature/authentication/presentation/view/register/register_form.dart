import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/routes/route_const.dart';
import '../../../../../../core/static/theme/src/theme_extensions/src/dimensions.dart';
import '../../../../../../core/static/theme/theme.dart';
import '../../../../../widgets/app_text_field.dart';
import '../../../../../widgets/custom_loading_indicator.dart';
import '../../../../../widgets/custom_toast.dart';
import '../../view_model/login_view_model.dart';

part 'part/form_fields.dart';
part 'part/password_fields.dart';
part 'part/submit_section.dart';

class RegisterForm extends ConsumerStatefulWidget {
  const RegisterForm({super.key});

  @override
  ConsumerState<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends ConsumerState<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final bool _obscurePassword = true;
  final bool _obscureConfirm = true;
  bool _acceptTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_acceptTerms) {
      CustomToast.showError(
        context,
        title: 'Terms required',
        description: 'You must accept the reporter code of conduct first.',
      );
      return;
    }
    if (_passwordController.text != _confirmPasswordController.text) {
      CustomToast.showError(
        context,
        title: 'Passwords do not match',
        description: 'Re-enter the same password in both fields.',
      );
      return;
    }

    final ok = await ref.read(authNotifierProvider.notifier).register(
          _emailController.text.trim(),
          _passwordController.text,
          _nameController.text.trim(),
        );
    if (!mounted) return;
    final auth = ref.read(authNotifierProvider);
    if (auth.user != null) {
      CustomToast.showSuccess(
        context,
        title: 'Welcome to Dengue Eye',
        description: 'Your reporter account is ready.',
      );
      context.go(RouteConst.report);
    } else if (auth.error != null) {
      CustomToast.showError(
        context,
        title: 'Sign up failed',
        description: auth.error!,
      );
    } else if (!ok) {
      CustomToast.showError(
        context,
        title: 'Sign up failed',
        description: 'Unknown error. Please try again.',
      );
    }
  }

  Widget _iconBadge(IconData icon) => Container(
        padding: EdgeInsets.all(const Dimensions().padding.p4.r),
        margin: EdgeInsets.all(const Dimensions().padding.p8.r),
        decoration: BoxDecoration(
          color: context.color.primary.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: context.color.primary),
      );

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authNotifierProvider);
    final data = _RegisterFormData(
      nameCtrl: _nameController,
      emailCtrl: _emailController,
      passwordCtrl: _passwordController,
      confirmCtrl: _confirmPasswordController,
      obscurePassword: _obscurePassword,
      obscureConfirm: _obscureConfirm,
      acceptTerms: _acceptTerms,
    );
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _nameEmailFields(context, data, _iconBadge),
          _registerPasswordFields(context, data, _iconBadge),
          _submitSection(context, ref, state, data,
            onToggleTerms: () => setState(() => _acceptTerms = !_acceptTerms),
            onSubmit: _submit,
          ),
        ],
      ),
    );
  }
}

class _RegisterFormData {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController passwordCtrl;
  final TextEditingController confirmCtrl;
  final bool obscurePassword;
  final bool obscureConfirm;
  final bool acceptTerms;

  const _RegisterFormData({
    required this.nameCtrl,
    required this.emailCtrl,
    required this.passwordCtrl,
    required this.confirmCtrl,
    required this.obscurePassword,
    required this.obscureConfirm,
    required this.acceptTerms,
  });
}
