import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/presentation/routing/router.dart';

class AuthGuard extends AutoRouteGuard {
  AuthGuard(this.context);
  final BuildContext context;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (context.read<AuthBloc>().state is AuthLoginState) {
      resolver.next(true);
    } else {
      // Гость: вместо молчаливого отказа ведём на вход.
      resolver.next(false);
      router.push(const LoginRoute());
    }
  }
}

class NotAuthGuard extends AutoRouteGuard {
  NotAuthGuard(this.context);
  final BuildContext context;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (context.read<AuthBloc>().state is! AuthLoginState) {
      resolver.next(true);
    } else {
      router.pop();
    }
  }
}
