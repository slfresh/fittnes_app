import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:fitness_app/core/theme/app_theme.dart';
import '../../data/providers/auth_providers.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isGoogleLoading = false;
  bool _isSignUp = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleAuth() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final authRepository = ref.read(authRepositoryProvider);
      
      if (_isSignUp) {
        final response = await authRepository.signUp(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );

        final needsConfirmation = response.user?.emailConfirmedAt == null;

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                needsConfirmation
                    ? 'Account created! Confirm the verification email, then sign in here.'
                    : 'Account created! You can now sign in.',
              ),
            ),
          );
          setState(() => _isSignUp = false);
        }
      } else {
        final response = await authRepository.signInWithEmail(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
        final isUnconfirmed = response.user?.emailConfirmedAt == null;
        if (isUnconfirmed) {
          if (mounted) {
            _showToast('Email not verified yet. Check your inbox to finish signup.', AppColors.accent);
          }
          return;
        }
        if (mounted) {
          context.go('/home');
        }
      }
    } catch (e) {
      if (mounted) {
        _showToast('Authentication failed: $e', AppColors.error);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _handleGoogleSignIn() async {
    setState(() => _isGoogleLoading = true);
    try {
      final authRepository = ref.read(authRepositoryProvider);
      final success = await authRepository.signInWithGoogle();
      if (!mounted) return;

      if (success) {
        context.go('/home');
      } else {
        _showToast('Google sign-in was cancelled.', AppColors.accent);
      }
    } catch (e) {
      if (mounted) {
        _showToast('Google sign-in failed: $e', AppColors.error);
      }
    } finally {
      if (mounted) {
        setState(() => _isGoogleLoading = false);
      }
    }
  }

  void _showToast(String message, Color background) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: background,
        content: Text(message, style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSignUp = _isSignUp;

    return Scaffold(
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF121B25), Color(0xFF0B111A)],
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight - 48),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _AuthHeader(isSignUp: isSignUp),
                      const SizedBox(height: 36),
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: AppColors.surfaceLight),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x22000000),
                              blurRadius: 24,
                              offset: Offset(0, 12),
                            ),
                          ],
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                style: theme.textTheme.bodyLarge,
                                decoration: const InputDecoration(
                                  labelText: 'Email',
                                  prefixIcon: Icon(Icons.alternate_email_rounded),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your email';
                                  }
                                  if (!value.contains('@')) {
                                    return 'Please enter a valid email';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: true,
                                style: theme.textTheme.bodyLarge,
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                                  suffixIcon: IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.visibility_outlined, color: AppColors.textSecondary),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your password';
                                  }
                                  if (value.length < 6) {
                                    return 'Password must be at least 6 characters';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 24),
                              FilledButton(
                                onPressed: _isLoading ? null : _handleAuth,
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  textStyle: theme.textTheme.labelLarge,
                                ),
                                child: _isLoading
                                    ? const CircularProgressIndicator(color: Colors.white)
                                    : Text(isSignUp ? 'Create Account' : 'Sign In'),
                              ),
                              const SizedBox(height: 18),
                              TextButton(
                                onPressed: _isLoading
                                    ? null
                                    : () {
                                        setState(() => _isSignUp = !_isSignUp);
                                      },
                                style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
                                child: Text(
                                  isSignUp
                                      ? 'Already have an account? Sign in'
                                      : 'Don\'t have an account? Create one',
                                ),
                              ),
                              const SizedBox(height: 24),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 1,
                                      color: AppColors.surfaceLight,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                    child: Text('or continue with', style: theme.textTheme.bodySmall),
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 1,
                                      color: AppColors.surfaceLight,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              OutlinedButton.icon(
                                onPressed: (_isGoogleLoading || _isLoading)
                                    ? null
                                    : _handleGoogleSignIn,
                                icon: _isGoogleLoading
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      )
                                    : Padding(
                                        padding: const EdgeInsets.only(right: 4.0),
                                        child: Image.asset(
                                          'assets/icons/google.png',
                                          width: 20,
                                          height: 20,
                                          errorBuilder: (context, error, stackTrace) =>
                                              const Icon(Icons.g_mobiledata_rounded, size: 24),
                                        ),
                                      ),
                                label: const Text('Continue with Google'),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 15),
                                  side: const BorderSide(color: AppColors.surfaceLight),
                                  textStyle: theme.textTheme.labelLarge,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      _FooterText(isSignUp: isSignUp),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AuthHeader extends StatelessWidget {
  const _AuthHeader({required this.isSignUp});

  final bool isSignUp;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isSignUp ? 'Let\'s ignite your goals' : 'Welcome back, athlete',
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          isSignUp
              ? 'Join the community and track your progress every day.'
              : 'Log in to keep your streak going and own the day.',
          style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class _FooterText extends StatelessWidget {
  const _FooterText({required this.isSignUp});

  final bool isSignUp;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          'By continuing, you agree to our Terms of Service and Privacy Policy.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary.withValues(alpha: 0.8)),
        ),
        const SizedBox(height: 16),
        if (!isSignUp)
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(foregroundColor: AppColors.accent),
            child: const Text('Forgot password?'),
          ),
      ],
    );
  }
}
