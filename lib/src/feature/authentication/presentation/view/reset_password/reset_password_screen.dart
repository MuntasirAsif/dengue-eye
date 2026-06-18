import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/routes/route_const.dart';
import '../../../../../../core/static/theme/src/theme_extensions/src/dimensions.dart';
import '../../../../../../core/static/theme/theme.dart';
import '../../../../../widgets/custom_loading_indicator.dart';
import '../../../../../widgets/custom_toast.dart';
import '../../view_model/password_recovery_view_model.dart';

part 'part/header_section.dart';
part 'part/password_fields.dart';
part 'part/submit_button.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  final String? token;

  const ResetPasswordScreen({super.key, this.token});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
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

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final token = widget.token;
    if (token == null || token.isEmpty) {
      CustomToast.showError(
        context,
        title: 'Invalid link',
        description:
            'This reset link is missing a token. Request a new one from the forgot password screen.',
      );
      return;
    }

    final ok = await ref
        .read(passwordRecoveryProvider.notifier)
        .submitReset(
          token: token,
          newPassword: _passwordController.text,
        );

    if (!mounted) return;
    final state = ref.read(passwordRecoveryProvider);
    if (state.didSucceed) {
      CustomToast.showSuccess(
        context,
        title: 'Password updated',
        description: 'You can now sign in with your new password.',
      );
      context.go(RouteConst.login);
    } else if (state.error != null) {
      CustomToast.showError(
        context,
        title: 'Reset failed',
        description: state.error!,
      );
    } else if (!ok) {
      CustomToast.showError(
        context,
        title: 'Reset failed',
        description: 'Unknown error. Please try again.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(passwordRecoveryProvider);
    final hasToken = (widget.token ?? '').isNotEmpty;
    final rpData = _ResetPasswordData(
      passwordCtrl: _passwordController,
      confirmCtrl: _confirmController,
      obscurePassword: _obscurePassword,
      obscureConfirm: _obscureConfirm,
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(RouteConst.login),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 600.w),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.padding.p16.r,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _headerSection(context, hasToken),
                      _resetPasswordFields(context, rpData, _iconBadge,
                        hasToken: hasToken,
                        onToggleObscurePassword: () =>
                            setState(() => _obscurePassword = !_obscurePassword),
                        onToggleObscureConfirm: () =>
                            setState(() => _obscureConfirm = !_obscureConfirm),
                      ),
                      _submitButton(context, state, hasToken, onSubmit: _submit),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResetPasswordData {
  final TextEditingController passwordCtrl;
  final TextEditingController confirmCtrl;
  final bool obscurePassword;
  final bool obscureConfirm;

  const _ResetPasswordData({
    required this.passwordCtrl,
    required this.confirmCtrl,
    required this.obscurePassword,
    required this.obscureConfirm,
  });
}
