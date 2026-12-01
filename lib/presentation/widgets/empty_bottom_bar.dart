import 'package:flutter/material.dart';

/// Пустая нижняя панель экрана деталей. Scaffold срезает нижний системный
/// отступ у тела, как только bottomNavigationBar не null, — голый
/// SizedBox.shrink оставлял контент под индикатором «Домой». Этот виджет
/// занимает ровно этот отступ.
class EmptyBottomBar extends StatelessWidget {
  const EmptyBottomBar({super.key});

  @override
  Widget build(BuildContext context) =>
      const SafeArea(top: false, child: SizedBox.shrink());
}
