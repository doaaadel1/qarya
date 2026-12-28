
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.spaceLg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppTheme.spaceLg),

              Text(
                'Qarya',
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall,
              ),

              const SizedBox(height: AppTheme.spaceXs),

              Text(
                'سكنك المريح بيوفر من تعب',
                textAlign: TextAlign.center,
                style: textTheme.bodySmall,
              ),

              const SizedBox(height: AppTheme.spaceLg),

              Text(
                'إنشاء حساب جديد',
                textAlign: TextAlign.center,
                style: textTheme.titleLarge,
              ),

              const SizedBox(height: AppTheme.spaceXs),

              Text(
                'مرحباً بك! انضم إلينا وابدأ رحلتك بسهولة',
                textAlign: TextAlign.center,
                style: textTheme.bodySmall,
              ),

              const SizedBox(height: AppTheme.spaceLg),

              Text(
                'Full Name',
                style: textTheme.labelMedium,
              ),

              const SizedBox(height: AppTheme.spaceSm),

               TextFormField(
                decoration: InputDecoration(
                  hintText: 'Enter your full name',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

 