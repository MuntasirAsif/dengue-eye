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

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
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

    final ok = await ref
        .read(passwordRecoveryProvider.notifier)
        .requestReset(_emailController.text.trim());

    if (!mounted) return;
    final state = ref.read(passwordRecoveryProvider);
    if (state.didSucceed) {
      CustomToast.showSuccess(
        context,
        title: 'Check your inbox',
        description:
            "If an account exists for that email, we've sent a reset link.",
      );
      context.go(RouteConst.login);
    } else if (state.error != null) {
      CustomToast.showError(
        context,
        title: 'Request failed',
        description: state.error!,
      );
    } else if (!ok) {
      CustomToast.showError(
        context,
        title: 'Request failed',
        description: 'Unknown error. Please try again.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(passwordRecoveryProvider);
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
                      20.verticalSpace,
                      Text(
                        'Forgot Password',
                        style: context.textStyle.headingLarge.copyWith(
                          color: context.color.primary,
                        ),
                      ),
                      8.verticalSpace,
                      Text(
                        "Forgot your password? We'll help you reset it.",
                        style: context.textStyle.bodyMedium,
                      ),
                      32.verticalSpace,
                      Text(
                        'Email',
                        style: context.textStyle.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      10.verticalSpace,
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.required(),
                          FormBuilderValidators.email(),
                        ]),
                        style: TextStyle(
                          color: context.color.text.primary,
                          fontSize: 12.sp,
                        ),
                        decoration: InputDecoration(
                          hintText: 'you@dengue.app',
                          filled: true,
                          fillColor: context.color.bgPanelSoft,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide:
                                BorderSide(color: context.color.borderSoft),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide:
                                BorderSide(color: context.color.borderSoft),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide:
                                BorderSide(color: context.color.primary),
                          ),
                          prefixIcon: _iconBadge(Icons.email_outlined),
                        ),
                        onFieldSubmitted: (_) => _submit(),
                      ),
                      24.verticalSpace,
                      SizedBox(
                        width: double.infinity,
                        height: 48.h,
                        child: FilledButton(
                          onPressed: state.isLoading ? null : _submit,
                          child: state.isLoading
                              ? const CustomLoadingIndicator()
                              : Text(
                                  'Send reset link',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w600,
                                    color: context.color.onPrimary,
                                  ),
                                ),
                        ),
                      ),
                      20.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Remembered your password? ',
                            style: context.textStyle.bodyMedium,
                          ),
                          GestureDetector(
                            onTap: () => context.go(RouteConst.login),
                            child: Text(
                              'Sign in',
                              style: context.textStyle.bodyMedium.copyWith(
                                color: context.color.primary,
                                decoration: TextDecoration.underline,
                                decorationColor: context.color.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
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
