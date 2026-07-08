import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import 'routes/app_router.dart';
import 'themes/app_theme.dart';
import 'viewmodels/nav_viewmodel.dart';
import 'viewmodels/portfolio_viewmodel.dart';
import 'viewmodels/theme_viewmodel.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeViewModel()),
        ChangeNotifierProvider(create: (_) => PortfolioViewModel()),
        ChangeNotifierProvider(create: (_) => NavViewModel()),
      ],
      child: Consumer<ThemeViewModel>(
        builder: (context, themeVm, _) {
          return MaterialApp.router(
            title: 'Nicy K Kabir — Flutter Developer Portfolio',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeVm.mode,
            routerConfig: appRouter,
          );
        },
      ),
    );
  }
}
