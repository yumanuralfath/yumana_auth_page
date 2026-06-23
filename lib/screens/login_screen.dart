// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/auth_result.dart';
import '../models/register_result.dart';
import '../models/forgot_password_result.dart';
import '../services/api_service.dart';
import '../widgets/custom_text_field.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode>? onThemeModeChanged;
  final Locale? locale;
  final ValueChanged<Locale>? onLocaleChanged;

  /// Callback to execute custom login logic.
  /// If provided, this callback will be used instead of [apiUrl].
  final Future<AuthResult> Function(String email, String password)? onLogin;

  /// API endpoint URL to perform login.
  /// Ignored if [onLogin] is provided.
  final String? apiUrl;

  /// Custom headers to send with the HTTP POST request to [apiUrl].
  final Map<String, String>? apiHeaders;

  /// Callback executed when login succeeds. Passes the access and refresh tokens.
  final void Function(String accessToken, String refreshToken) onLoginSuccess;

  /// Optional callback executed when login fails.
  /// If null, a default SnackBar error message will be displayed.
  final void Function(String errorMessage)? onLoginError;

  /// Callback to execute custom register logic.
  final Future<RegisterResult> Function(String username, String email, String password)? onRegister;

  /// API endpoint URL to perform registration.
  final String? registerApiUrl;

  /// Callback executed when registration succeeds.
  final void Function(String message)? onRegisterSuccess;

  /// Callback executed when registration fails.
  final void Function(String errorMessage)? onRegisterError;

  /// Callback to execute custom forgot password logic.
  final Future<ForgotPasswordResult> Function(String email)? onForgotPassword;

  /// API endpoint URL to perform forgot password.
  final String? forgotPasswordApiUrl;

  /// Callback executed when forgot password request succeeds.
  final void Function(String message)? onForgotPasswordSuccess;

  /// Callback executed when forgot password request fails.
  final void Function(String errorMessage)? onForgotPasswordError;

  /// Optional custom tap handlers to override built-in navigation
  final VoidCallback? onRegisterTap;
  final VoidCallback? onForgotPasswordTap;

  const LoginScreen({
    super.key,
    this.themeMode = ThemeMode.system,
    this.onThemeModeChanged,
    this.locale,
    this.onLocaleChanged,
    this.onLogin,
    this.apiUrl,
    this.apiHeaders,
    required this.onLoginSuccess,
    this.onLoginError,
    this.onRegister,
    this.registerApiUrl,
    this.onRegisterSuccess,
    this.onRegisterError,
    this.onForgotPassword,
    this.forgotPasswordApiUrl,
    this.onForgotPasswordSuccess,
    this.onForgotPasswordError,
    this.onRegisterTap,
    this.onForgotPasswordTap,
  }) : assert(onLogin != null || apiUrl != null, 'Either onLogin or apiUrl must be provided');

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_isLoading) return;
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      final email = _emailController.text.trim();
      final password = _passwordController.text;

      AuthResult result;
      if (widget.onLogin != null) {
        try {
          result = await widget.onLogin!(email, password);
        } catch (e) {
          result = AuthResult.failure(e.toString());
        }
      } else if (widget.apiUrl != null) {
        result = await ApiService.loginWithApi(
          apiUrl: widget.apiUrl!,
          email: email,
          password: password,
          headers: widget.apiHeaders,
        );
      } else {
        result = AuthResult.failure('Authentication configuration is missing');
      }

      if (mounted) {
        setState(() {
          _isLoading = false;
        });

        if (result.success) {
          widget.onLoginSuccess(result.accessToken!, result.refreshToken!);
        } else {
          final errorMsg = result.errorMessage ?? 'Authentication failed';
          if (widget.onLoginError != null) {
            widget.onLoginError!(errorMsg);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMsg),
                backgroundColor: Theme.of(context).colorScheme.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final screenWidth = MediaQuery.of(context).size.width;
    final isLargeScreen = screenWidth > 600;

    Widget formContent = Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // App Logo / Icon
          Icon(
            Icons.lock_person_outlined,
            size: 80,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 24),

          // Welcome Title
          Text(
            l10n.welcomeBack,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.signInToContinue,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 32),

          // Email Field
          CustomTextField(
            controller: _emailController,
            labelText: l10n.email,
            hintText: l10n.emailHint,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icons.email_rounded,
            enabled: !_isLoading,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.emailEmpty;
              }
              final emailRegex = RegExp(
                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
              );
              if (!emailRegex.hasMatch(value.trim())) {
                return l10n.emailInvalid;
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Password Field
          CustomTextField(
            controller: _passwordController,
            labelText: l10n.password,
            hintText: l10n.passwordHint,
            isPassword: _obscurePassword,
            prefixIcon: Icons.lock_rounded,
            enabled: !_isLoading,
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
              onPressed: _isLoading
                  ? null
                  : () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return l10n.passwordEmpty;
              }
              if (value.length < 6) {
                return l10n.passwordTooShort;
              }
              return null;
            },
          ),
          const SizedBox(height: 12),

          // Forgot Password link
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: _isLoading
                  ? null
                  : () {
                      if (widget.onForgotPasswordTap != null) {
                        widget.onForgotPasswordTap!();
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForgotPasswordScreen(
                              themeMode: widget.themeMode,
                              onThemeModeChanged: widget.onThemeModeChanged,
                              locale: widget.locale,
                              onLocaleChanged: widget.onLocaleChanged,
                              onForgotPassword: widget.onForgotPassword,
                              apiUrl: widget.forgotPasswordApiUrl,
                              apiHeaders: widget.apiHeaders,
                              onForgotPasswordSuccess: widget.onForgotPasswordSuccess,
                              onForgotPasswordError: widget.onForgotPasswordError,
                            ),
                          ),
                        );
                      }
                    },
              child: Text(l10n.forgotPassword),
            ),
          ),
          const SizedBox(height: 16),

          // Login Button
          FilledButton(
            onPressed: _isLoading ? null : _handleLogin,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: _isLoading
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        theme.colorScheme.onPrimary,
                      ),
                    ),
                  )
                : Text(
                    l10n.login,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
          const SizedBox(height: 24),

          // Sign Up alternative
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                l10n.dontHaveAccount,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              TextButton(
                onPressed: _isLoading
                    ? null
                    : () {
                        if (widget.onRegisterTap != null) {
                          widget.onRegisterTap!();
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RegisterScreen(
                                themeMode: widget.themeMode,
                                onThemeModeChanged: widget.onThemeModeChanged,
                                locale: widget.locale,
                                onLocaleChanged: widget.onLocaleChanged,
                                onRegister: widget.onRegister,
                                apiUrl: widget.registerApiUrl,
                                apiHeaders: widget.apiHeaders,
                                onRegisterSuccess: widget.onRegisterSuccess,
                                onRegisterError: widget.onRegisterError,
                              ),
                            ),
                          );
                        }
                      },
                child: Text(l10n.registerNow),
              ),
            ],
          ),
        ],
      ),
    );

    // Apply card design & glassmorphic aesthetics on large screen (web/desktop)
    Widget bodyContent;
    if (isLargeScreen) {
      bodyContent = Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withOpacity(isDark ? 0.7 : 0.85),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withOpacity(isDark ? 0.2 : 0.4),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        padding: const EdgeInsets.all(40),
        constraints: const BoxConstraints(maxWidth: 460),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: formContent,
          ),
        ),
      );
    } else {
      bodyContent = Container(
        constraints: const BoxConstraints(maxWidth: 400),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: formContent,
      );
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    theme.colorScheme.surface,
                    theme.colorScheme.surface.withRed(15).withBlue(25),
                  ]
                : [
                    theme.colorScheme.surface,
                    theme.colorScheme.primaryContainer.withOpacity(0.12),
                  ],
          ),
        ),
        child: Stack(
          children: [
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: bodyContent,
                ),
              ),
            ),
            if (widget.onThemeModeChanged != null || widget.onLocaleChanged != null)
              Positioned(
                top: 16,
                right: 16,
                child: SafeArea(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.onLocaleChanged != null)
                        PopupMenuButton<Locale>(
                          icon: const Icon(Icons.translate_outlined),
                          tooltip: 'Ubah Bahasa / Change Language',
                          onSelected: (Locale locale) {
                            widget.onLocaleChanged?.call(locale);
                          },
                          itemBuilder: (BuildContext context) =>
                              <PopupMenuEntry<Locale>>[
                                const PopupMenuItem<Locale>(
                                  value: Locale('id'),
                                  child: Text('Bahasa Indonesia'),
                                ),
                                const PopupMenuItem<Locale>(
                                  value: Locale('en'),
                                  child: Text('English'),
                                ),
                              ],
                        ),
                      if (widget.onThemeModeChanged != null)
                        IconButton(
                          icon: Icon(
                            isDark
                                ? Icons.light_mode_outlined
                                : Icons.dark_mode_outlined,
                          ),
                          onPressed: () {
                            final newMode = isDark ? ThemeMode.light : ThemeMode.dark;
                            widget.onThemeModeChanged?.call(newMode);
                          },
                          tooltip: isDark ? l10n.lightMode : l10n.darkMode,
                        ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
