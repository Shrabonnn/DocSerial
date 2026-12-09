import 'package:doctor_queue/routes/routes.dart';
import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/utils/theme/app_theme.dart';
import 'package:doctor_queue/widget/connectivity_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme();

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Light / dark follow the phone setting.
      theme: appTheme.light,
      darkTheme: appTheme.dark,
      themeMode: ThemeMode.system,

      // English + Bangla
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('bn')],

      initialRoute: RoutesName.splash_screen,
      onGenerateRoute: Routes.generateRoute,

      // Stops the white flash between pages.
      builder: (context, child) {
        return ColoredBox(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: ConnectivityBanner(child: child!),
        );
      },
    );
  }
}