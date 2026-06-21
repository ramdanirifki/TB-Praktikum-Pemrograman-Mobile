import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_dimensions.dart';
import '../providers/auth_provider.dart';
import '../providers/register_provider.dart';
import '../widgets/auth_form_field.dart';

class RegisterScreen extends ConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(registerFormProvider);
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Account'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppDimensions.paddingXl),
            Text(
              'Join Us',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppDimensions.paddingSm),
            Text(
              'Create your account to get started',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.6),
                  ),
            ),
            const SizedBox(height: AppDimensions.paddingXl),
            AuthFormField(
              label: 'Name',
              hint: 'Enter your full name',
              prefixIcon: const Icon(Icons.person_outlined),
              errorText: formState.nameError,
              onChanged: (value) =>
                  ref.read(registerFormProvider.notifier).setName(value),
            ),
            const SizedBox(height: AppDimensions.paddingMd),
            AuthFormField(
              label: 'Email',
              hint: 'Enter your email',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined),
              errorText: formState.emailError,
              onChanged: (value) =>
                  ref.read(registerFormProvider.notifier).setEmail(value),
            ),
            const SizedBox(height: AppDimensions.paddingMd),
            AuthFormField(
              label: 'Password',
              hint: 'Create a password',
              obscureText: true,
              prefixIcon: const Icon(Icons.lock_outlined),
              errorText: formState.passwordError,
              onChanged: (value) =>
                  ref.read(registerFormProvider.notifier).setPassword(value),
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            FilledButton(
              onPressed: formState.isValid && !authState.isLoading
                  ? () {
                      ref.read(registerFormProvider.notifier).validateAll();
                      if (formState.isValid) {
                        ref.read(authProvider.notifier).register(
                              formState.name,
                              formState.email,
                              formState.password,
                            );
                      }
                    }
                  : null,
              child: authState.isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Create Account'),
            ),
            const SizedBox(height: AppDimensions.paddingMd),
            if (authState.hasError)
              Text(
                authState.error.toString(),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                ),
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: AppDimensions.paddingMd),
            TextButton(
              onPressed: () {
                // Will navigate to login in Phase 3
              },
              child: const Text('Already have an account? Sign In'),
            ),
          ],
        ),
      ),
    );
  }
}
