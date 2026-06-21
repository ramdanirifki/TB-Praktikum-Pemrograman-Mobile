import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_dimensions.dart';
import '../providers/auth_provider.dart';
import '../providers/login_provider.dart';
import '../widgets/auth_form_field.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(loginFormProvider);
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign In'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppDimensions.paddingXl),
            Text(
              'Welcome Back',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppDimensions.paddingSm),
            Text(
              'Sign in to continue',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.6),
                  ),
            ),
            const SizedBox(height: AppDimensions.paddingXl),
            AuthFormField(
              label: 'Email',
              hint: 'Enter your email',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined),
              errorText: formState.emailError,
              onChanged: (value) =>
                  ref.read(loginFormProvider.notifier).setEmail(value),
            ),
            const SizedBox(height: AppDimensions.paddingMd),
            AuthFormField(
              label: 'Password',
              hint: 'Enter your password',
              obscureText: true,
              prefixIcon: const Icon(Icons.lock_outlined),
              errorText: formState.passwordError,
              onChanged: (value) =>
                  ref.read(loginFormProvider.notifier).setPassword(value),
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            FilledButton(
              onPressed: formState.isValid && !authState.isLoading
                  ? () {
                      ref.read(loginFormProvider.notifier).validateAll();
                      if (formState.isValid) {
                        ref.read(authProvider.notifier).login(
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
                  : const Text('Sign In'),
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
                // Will navigate to register in Phase 3
              },
              child: const Text("Don't have an account? Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}
