import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/logic/screens/profile/profile_screen_cubit.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/filters/filter_sheet_scaffold.dart';
import 'package:megaladon/presentation/widgets/message/auth_message.dart';

/// Меню «Создать»: услуга (только исполнителю или магазину), объявление,
/// заказ. Тот же каркас, что у шторок фильтра, без сброса и кнопки.
class AddAnythingBottomSheet extends StatelessWidget {
  const AddAnythingBottomSheet({super.key});

  Future<void> show(BuildContext context) => showSheet<void>(context, this);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) => FilterSheetScaffold(
        title: l10n.create,
        children: [
          if (state is AuthLoginState) ...[
            BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
              builder: (context, state) => Visibility(
                visible:
                    state.user?.executor != null || state.user?.store != null,
                child: _CreateTile(
                  icon: Icons.handyman_outlined,
                  title: l10n.service,
                  route: const CreateServiceRoute(),
                ),
              ),
            ),
            _CreateTile(
              icon: Icons.sell_outlined,
              title: l10n.ad,
              route: const CreateAdRoute(),
            ),
            _CreateTile(
              icon: Icons.assignment_outlined,
              title: l10n.order2,
              route: const CreateOrderRoute(),
            ),
          ] else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: AuthMessage(continueText: l10n.to_create_an_ad_or_order),
            ),
        ],
      ),
    );
  }
}

class _CreateTile extends StatelessWidget {
  const _CreateTile(
      {required this.icon, required this.title, required this.route});
  final IconData icon;
  final String title;
  final PageRouteInfo route;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: scheme.tertiary,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: scheme.onTertiary),
        ),
        alignment: Alignment.center,
        child: Icon(icon, color: scheme.primary),
      ),
      title: Text(title),
      trailing: Icon(Icons.chevron_right, color: scheme.secondary),
      onTap: () => context.router.navigate(route),
    );
  }
}
