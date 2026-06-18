import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/static/theme/theme.dart';
import 'register_form.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create account'),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    20.verticalSpace,
                    Center(
                      child: Text(
                        'Join Dengue Eye',
                        style: context.textStyle.headingLarge.copyWith(
                          color: context.color.primary,
                        ),
                      ),
                    ),
                    8.verticalSpace,
                    Center(
                      child: Text(
                        'Field reporters help map dengue risk in Bangladesh.',
                        textAlign: TextAlign.center,
                        style: context.textStyle.bodyMedium,
                      ),
                    ),
                    24.verticalSpace,
                    const RegisterForm(),
                    20.verticalSpace,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
