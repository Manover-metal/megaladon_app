import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/data/repositories/user_repository.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/profile/profile_screen_cubit.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'package:megaladon/presentation/widgets/auth/auth_scaffold.dart';
import 'package:megaladon/presentation/widgets/buttons/elevated_button.dart';
import 'package:megaladon/presentation/widgets/form/field/text_field.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/city_picker.dart';
import 'package:megaladon/presentation/widgets/loader.dart';
import 'package:megaladon/presentation/widgets/snackbars/custom_snackbar.dart';

/// Изменение аккаунта: имя и город (PUT /user/profile). Два поля — состояние
/// держим в самом экране, без отдельного блока и form-кубита.
class ChangeProfileScreen extends StatefulWidget {
  const ChangeProfileScreen({super.key});

  @override
  State<ChangeProfileScreen> createState() => _ChangeProfileScreenState();
}

class _ChangeProfileScreenState extends State<ChangeProfileScreen> {
  late final TextEditingController _name;
  late final CityPickerController _city;
  bool _loading = false;
  String? _nameError;

  @override
  void initState() {
    super.initState();
    final user = context.read<ProfileScreenCubit>().state.user;
    _name = TextEditingController(text: user?.name);
    _city = CityPickerController(city: user?.city);
  }

  @override
  void dispose() {
    _name.dispose();
    _city.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final name = _name.text.trim();
    // Бэкенд требует min:2 — ловим тут, чтобы не гонять запрос.
    setState(
        () => _nameError = name.length < 2 ? l10n.form_error_name_empty : null);
    if (_nameError != null || _loading) return;

    setState(() => _loading = true);
    final profile = context.read<ProfileScreenCubit>();
    final router = context.router;
    try {
      await UserRepository().changeProfile(name: name, cityId: _city.value?.id);
      await profile.updateData();
      unawaited(
          router.navigate(const InitialRouter(children: [ProfileRouter()])));
    } catch (e) {
      if (!mounted) return;
      final error =
          e is DioException ? ErrorModel.parseDio(e) : ErrorModel.nothing;
      CustomSnackBar.error(Text(
        error.messages.isNotEmpty ? error.messages.first : l10n.unknown_error,
      )).view(context);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AuthScaffold(
      title: l10n.edit_profile,
      children: [
        AuthHeading(title: l10n.edit_profile),
        const SizedBox(height: 20),
        AuthFieldGroup(
          children: [
            TextFieldApp(
              label: l10n.name,
              controller: _name,
              errorText: _nameError,
            ),
            CityPicker(label: l10n.city, controller: _city),
          ],
        ),
        const SizedBox(height: 20),
        if (_loading)
          ElevatedButtonApp(
            onPressed: () {},
            child: Loader(color: Theme.of(context).colorScheme.surface),
          )
        else
          ElevatedButtonApp(text: l10n.save_changes, onPressed: _save),
      ],
    );
  }
}
