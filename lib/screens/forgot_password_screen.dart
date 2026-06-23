// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/forgot_password_result.dart';
import '../services/api_service.dart';
import '../widgets/custom_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode>? onThemeModeChanged;
  final Locale? locale;
  final ValueChanged<Locale>? onLocaleChanged;

  /// Callback to execute custom forgot password logic.
  /// If provided, this callback will be used instead of [apiUrl].
  final Future<ForgotPasswordResult> Function(String email)? onForgotPassword;

  /// API endpoint URL to perform password reset request.
  /// Ignored if [onForgotPassword] is provided.
  final String? apiUrl;

  /// Custom headers to send with the HTTP POST request to [apiUrl].
  final Map<String, String>? apiHeaders;

  /// Callback executed when forgot password request succeeds. Passes the success message.
  final void Function(String message)? onForgotPasswordSuccess;

  /// Callback executed when forgot password request fails.
  final void Function(String errorMessage)? onForgotPasswordError;

  const ForgotPasswordScreen({
    super.key,
    this.themeMode = ThemeMode.system,
    this.onThemeModeChanged,
    this.locale,
    this.onLocaleChanged,
    this.onForgotPassword,
    this.apiUrl,
    this.apiHeaders,
    this.onForgotPasswordSuccess,
    this.onForgotPasswordError,
  }) : assert(onForgotPassword != null || apiUrl != null, 'Either onForgotPassword or apiUrl must be provided');

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleForgotPassword() async {
    if (_isLoading) return;
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      final email = _emailController.text.trim();

      ForgotPasswordResult result;
      if (widget.onForgotPassword != null) {
        try {
          result = await widget.onForgotPassword!(email);
        } catch (e) {
          result = ForgotPasswordResult.failure(e.toString());
        }
      } else if (widget.apiUrl != null) {
        result = await ApiService.forgotPasswordWithApi(
          apiUrl: widget.apiUrl!,
          email: email,
          headers: widget.apiHeaders,
        );
      } else {
        result = ForgotPasswordResult.failure('Forgot password configuration is missing');
      }

      if (mounted) {
        setState(() {
          _isLoading = false;
        });

        final l10n = AppLocalizations.of(context)!;

        if (result.success) {
          final successMsg = result.message ?? l10n.resetLinkSentDefault;

          // Call callback
          widget.onForgotPasswordSuccess?.call(successMsg);

          // Show beautiful success dialog
          _showSuccessDialog(successMsg);
        } else {
          final errorMsg = result.errorMessage ?? 'Password reset request failed';
          if (widget.onForgotPasswordError != null) {
            widget.onForgotPasswordError!(errorMsg);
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

  void _showSuccessDialog(String message) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            icon: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.green.withOpacity(0.1),
              child: const Icon(
                Icons.mark_email_read_rounded,
                color: Colors.green,
                size: 40,
              ),
            ),
            title: Text(
              l10n.forgotPasswordTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              TextButton(
                onPressed: () {
                  // Close dialog
                  Navigator.of(context).pop();
                  // Go back to login
                  Navigator.of(this.context).pop();
                },
                child: Text(
                  l10n.backToLogin,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        );
      },
    );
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
          // Header / Icon
          Icon(
            Icons.lock_reset_rounded,
            size: 80,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 24),

          // Title
          Text(
            l10n.forgotPasswordTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.forgotPasswordSubtitle,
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
          const SizedBox(height: 24),

          // Submit Button
          FilledButton(
            onPressed: _isLoading ? null : _handleForgotPassword,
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
                    l10n.sendResetLink,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
          const SizedBox(height: 24),

          // Back to Login link
          TextButton(
            onPressed: _isLoading
                ? null
                : () {
                    Navigator.of(context).pop();
                  },
            child: Text(
              l10n.backToLogin,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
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
            // Back Button at Top Left
            Positioned(
              top: 16,
              left: 16,
              child: SafeArea(
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: _isLoading
                      ? null
                      : () {
                          Navigator.of(context).pop();
                        },
                  tooltip: l10n.backToLogin,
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
