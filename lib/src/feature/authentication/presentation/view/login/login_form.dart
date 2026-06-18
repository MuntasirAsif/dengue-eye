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
import '../../../data/service/google_auth_service.dart';
import '../../view_model/login_view_model.dart';

part 'part/email_field.dart';
part 'part/password_field.dart';
part 'part/remember_forgot_row.dart';
part 'part/sign_in_button.dart';
part 'part/google_sign_in_button.dart';

class SignInForm extends ConsumerWidget {
  const SignInForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _emailField(context, ref, emailController),
          _passwordField(context, ref, passwordController),
          _rememberForgotRow(context, ref),
          _signInButton(
            context,
            ref,
            formKey,
            emailController,
            passwordController,
          ),
          16.verticalSpace,
          Center(child: _googleSignInButton(context, ref)),
          32.verticalSpace,
        ],
      ),
    );
  }
}
