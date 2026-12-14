import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/auth/password_recovery/password_recovery_cubit.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'package:megaladon/presentation/widgets/auth/auth_scaffold.dart';
import 'package:megaladon/presentation/widgets/buttons/elevated_button.dart';
import 'package:megaladon/presentation/widgets/form/field/phone_field.dart';
import 'package:megaladon/presentation/widgets/loader.dart';
import 'package:megaladon/presentation/widgets/snackbars/custom_snackbar.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late TextEditingController _phone;

  @override
  void initState() {
    _phone = TextEditingController(text: '+7');
    super.initState();
  }

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  void _send() {
    final cubit = context.read<PasswordRecoveryCubit>();
    if (cubit.checkStep1(phone: _phone.value.text)) {
      cubit.sendCode(phone: _phone.value.text);
    }
  }

  void _listener(BuildContext context, PasswordRecoveryState state) {
    if (state.status == PasswordRecoveryStatus.success) {
      context.router.push(ResetPasswordRoute(phone: _phone.value.text));
    } else if (state.status == PasswordRecoveryStatus.error) {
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
    return BlocConsumer<PasswordRecoveryCubit, PasswordRecoveryState>(
      listener: _listener,
      builder: (context, state) => AuthScaffold(
        title: l10n.password_recovery,
        children: [
          AuthHeading(
              title: l10n.password_recovery,
              subtitle: l10n.recoveryPhoneSubtitle),
          const SizedBox(height: 20),
          AuthFieldGroup(children: [
            PhoneField(
              label: l10n.your_phone_number,
              controller: _phone,
              errorText: state.phone.displayError?.localize(l10n),
            ),
          ]),
          const SizedBox(height: 20),
          if (state.status == PasswordRecoveryStatus.loading)
            ElevatedButtonApp(
              onPressed: () {},
              child: Loader(color: Theme.of(context).colorScheme.surface),
            )
          else
            ElevatedButtonApp(text: l10n.send_the_code, onPressed: _send),
        ],
      ),
    );
  }
}
