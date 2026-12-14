import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/core/locale_storage/secure_locale_storage.dart';
import 'package:megaladon/data/repositories/auth/auth_repository.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/auth/password_recovery/password_recovery_cubit.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'package:megaladon/presentation/widgets/auth/auth_scaffold.dart';
import 'package:megaladon/presentation/widgets/buttons/elevated_button.dart';
import 'package:megaladon/presentation/widgets/buttons/outlined_button.dart';
import 'package:megaladon/presentation/widgets/form/field/password_field.dart';
import 'package:megaladon/presentation/widgets/loader.dart';
import 'package:megaladon/presentation/widgets/snackbars/custom_snackbar.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({required this.phone, super.key});
  final String phone;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  static const _cooldownSeconds = 60;

  late PinInputController _code;
  late TextEditingController _password;
  late TextEditingController _passwordConfirmation;
  Timer? _timer;
  int _secondsLeft = _cooldownSeconds;

  void _startCooldown() {
    _timer?.cancel();
    setState(() => _secondsLeft = _cooldownSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft <= 1) timer.cancel();
      setState(() => _secondsLeft--);
    });
  }

  String get _cooldownLabel =>
      '${_secondsLeft ~/ 60}:${(_secondsLeft % 60).toString().padLeft(2, '0')}';

  // Повтор идёт мимо общего PasswordRecoveryCubit: его success слушает экран
  // ввода телефона под нами и снова открыл бы этот экран.
  Future<void> _resend() async {
    try {
      await AuthRepository(localeStorage: SecureLocaleStorageImpl())
          .forgotPassword(phone: widget.phone);
      _startCooldown();
      if (mounted) {
        CustomSnackBar.success(
          Text(AppLocalizations.of(context)!.code_sent_again),
        ).view(context);
      }
    } catch (_) {
      if (mounted) {
        CustomSnackBar.error(
          Text(AppLocalizations.of(context)!.unknown_error),
        ).view(context);
      }
    }
  }

  @override
  void initState() {
    _code = PinInputController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startCooldown());
    _password = TextEditingController();
    _passwordConfirmation = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    _password.dispose();
    _passwordConfirmation.dispose();
    super.dispose();
  }

  void _submit() {
    final cubit = context.read<PasswordRecoveryCubit>();
    if (cubit.checkStep2(
      code: _code.text,
      password: _password.value.text,
      passwordConfirmation: _passwordConfirmation.value.text,
    )) {
      cubit.resetPassword(
        phone: widget.phone,
        code: _code.text,
        password: _password.value.text,
        passwordConfirmation: _passwordConfirmation.value.text,
      );
    }
  }

  void _listener(BuildContext context, PasswordRecoveryState state) {
    if (state.status == PasswordRecoveryStatus.success2) {
      CustomSnackBar.success(
        Text(AppLocalizations.of(context)!.password_changed_successfully),
      ).view(context);
      // Возвращаемся к уже существующему экрану логина в стеке
      // (под ним остаётся InitialRouter с табами), а не пересоздаём стек —
      // иначе каркас приложения теряется и с логина некуда выйти.
      context.router
          .popUntil((route) => route.settings.name == LoginRoute.name);
    } else if (state.status == PasswordRecoveryStatus.error2) {
      _code.clear();
      CustomSnackBar.error(
        Text(state.error?.messages.isNotEmpty == true
            ? state.error!.messages.first
            : AppLocalizations.of(context)!.unknown_error),
      ).view(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return BlocConsumer<PasswordRecoveryCubit, PasswordRecoveryState>(
      listener: _listener,
      builder: (context, state) => AuthScaffold(
        title: l10n.password_recovery,
        children: [
          AuthHeading(
              title: l10n.reset_password,
              subtitle: l10n.recoveryCodeSubtitle(widget.phone)),
          const SizedBox(height: 20),
          MaterialPinField(
            pinController: _code,
            length: 6,
            theme: MaterialPinTheme(
              borderRadius: BorderRadius.circular(10),
              borderWidth: 1,
              fillColor: scheme.tertiary,
              borderColor: scheme.onTertiary,
              filledBorderColor: scheme.primary,
              focusedBorderColor: scheme.primary,
            ),
            onChanged: (value) {},
          ),
          if (state.code.displayError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                state.code.displayError!.localize(l10n),
                style: TextStyle(color: scheme.error, fontSize: 12),
              ),
            ),
          const SizedBox(height: 16),
          AuthFieldGroup(children: [
            PasswordFieldApp(
              label: l10n.choose_password,
              controller: _password,
              errorText: state.password.displayError?.localize(l10n),
            ),
            PasswordFieldApp(
              label: l10n.confirm_the_password,
              controller: _passwordConfirmation,
              errorText:
                  state.passwordConfirmation.displayError?.localize(l10n),
            ),
          ]),
          const SizedBox(height: 20),
          if (state.status == PasswordRecoveryStatus.loading2)
            ElevatedButtonApp(
              onPressed: () {},
              child: Loader(color: Theme.of(context).colorScheme.surface),
            )
          else
            ElevatedButtonApp(text: l10n.reset_password, onPressed: _submit),
          const SizedBox(height: 8),
          OutlinedButtonApp(
            text: _secondsLeft > 0
                ? l10n.resend_code_in(_cooldownLabel)
                : l10n.send_code_again,
            onPressed: _secondsLeft > 0 ? null : _resend,
          ),
        ],
      ),
    );
  }
}
