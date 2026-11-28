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
                child: SheetTile(
                  icon: Icons.handyman_outlined,
                  title: l10n.service,
                  onTap: () =>
                      context.router.navigate(const CreateServiceRoute()),
                ),
              ),
            ),
            SheetTile(
              icon: Icons.sell_outlined,
              title: l10n.ad,
              onTap: () => context.router.navigate(const CreateAdRoute()),
            ),
            SheetTile(
              icon: Icons.assignment_outlined,
              title: l10n.order2,
              onTap: () => context.router.navigate(const CreateOrderRoute()),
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
