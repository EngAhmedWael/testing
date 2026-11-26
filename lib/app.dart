import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/constants/app_strings.dart';
import 'core/responsive/responsive.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/mock_home_repository.dart';
import 'presentation/home/view/home_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: AppTheme.light,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Fonts follow the same scale as the layout, so text and boxes grow
      // together on tablets / desktop. The user's own text scale is kept
      // but clamped so fixed-height cards never overflow.
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        final userScale =
            (mediaQuery.textScaler.scale(14) / 14).clamp(0.9, 1.1).toDouble();
        final layoutScale = Responsive.scaleFor(mediaQuery.size.width);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: TextScaler.linear(userScale * layoutScale),
          ),
          child: child!,
        );
      },
      home: const HomeScreen(repository: MockHomeRepository()),
    );
  }
}
