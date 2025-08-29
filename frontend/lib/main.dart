import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/main_theme.dart';
import 'package:frontend/screens/authentication/login_screen.dart';
import 'package:frontend/screens/crud/list_screen.dart';
import 'package:frontend/screens/settings/setting_screen.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    final defaultLocale = const Locale('en');
    final deviceLocale = View.of(context).platformDispatcher.locale;
    final isLocaleSupported = AppLocalizations.supportedLocales.contains(
      deviceLocale,
    );

    return MaterialApp(
      title: 'My App',
      theme: mainTheme(),
      locale: _locale ?? (isLocaleSupported ? deviceLocale : defaultLocale),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // English
        Locale('fr'), // French
      ],
      home: MainVisualArchitecture(onLocaleChange: setLocale),
    );
  }
}

class MainVisualArchitecture extends StatefulWidget {
  final Function(Locale) onLocaleChange;

  const MainVisualArchitecture({super.key, required this.onLocaleChange});

  @override
  State<MainVisualArchitecture> createState() => _MainVisualArchitectureState();
}

class _MainVisualArchitectureState extends State<MainVisualArchitecture> {
  int _pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: NavigationBar(
          onDestinationSelected: (int index) {
            setState(() {
              _pageIndex = index;
            });
          },
          indicatorColor: theme.textTheme.titleLarge?.color,
          selectedIndex: _pageIndex,
          destinations: <Widget>[
            NavigationDestination(
              selectedIcon: Icon(Icons.account_circle, color: Colors.white),
              icon: Icon(Icons.account_circle_outlined, color: Colors.grey),
              label: AppLocalizations.of(context)?.login ?? "login",
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.settings, color: Colors.white),
              icon: Icon(Icons.settings, color: Colors.grey),
              label: AppLocalizations.of(context)?.settings ?? "settings",
            ),
            NavigationDestination(
              icon: Badge(child: Icon(Icons.notifications_sharp)),
              label: 'Notifications',
            ),
            // NavigationDestination(
            //   icon: Badge(label: Text('2'), child: Icon(Icons.messenger_sharp)),
            //   label: 'Messages',
            // ),
          ],
        ),
        body: <Widget>[
          /// Home page
          Card(
            shadowColor: Colors.transparent,
            margin: const EdgeInsets.all(8.0),
            child: SizedBox.expand(
              child: LoginScreen(
                onLoginSuccess: () {
                  setState(() {
                    _pageIndex = 2;
                  });
                },
              ),
            ),
          ),
          Card(
            shadowColor: Colors.transparent,
            margin: const EdgeInsets.all(8.0),
            child: SizedBox.expand(
              child: SettingScreen(onLocaleChange: widget.onLocaleChange),
            ),
          ),
          Card(
            shadowColor: Colors.transparent,
            margin: const EdgeInsets.all(8.0),
            child: SizedBox.expand(child: ListScreen()),
          ),

          /// Notifications page
          // const Padding(
          //   padding: EdgeInsets.all(8.0),
          //   child: Column(
          //     children: <Widget>[
          //       Card(
          //         child: ListTile(
          //           leading: Icon(Icons.notifications_sharp),
          //           title: Text('Notification 1'),
          //           subtitle: Text('This is a notification'),
          //         ),
          //       ),
          //       Card(
          //         child: ListTile(
          //           leading: Icon(Icons.notifications_sharp),
          //           title: Text('Notification 2'),
          //           subtitle: Text('This is a notification'),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),

          /// Messages page
          // ListView.builder(
          //   reverse: true,
          //   itemCount: 2,
          //   itemBuilder: (BuildContext context, int index) {
          //     if (index == 0) {
          //       return Align(
          //         alignment: Alignment.centerRight,
          //         child: Container(
          //           margin: const EdgeInsets.all(8.0),
          //           padding: const EdgeInsets.all(8.0),
          //           decoration: BoxDecoration(
          //             color: theme.colorScheme.primary,
          //             borderRadius: BorderRadius.circular(8.0),
          //           ),
          //           child: Text(
          //             'Hello',
          //             style: theme.textTheme.bodyLarge!.copyWith(
          //               color: theme.colorScheme.onPrimary,
          //             ),
          //           ),
          //         ),
          //       );
          //     }
          //     return Align(
          //       alignment: Alignment.centerLeft,
          //       child: Container(
          //         margin: const EdgeInsets.all(8.0),
          //         padding: const EdgeInsets.all(8.0),
          //         decoration: BoxDecoration(
          //           color: theme.colorScheme.primary,
          //           borderRadius: BorderRadius.circular(8.0),
          //         ),
          //         child: Text(
          //           'Hi!',
          //           style: theme.textTheme.bodyLarge!.copyWith(
          //             color: theme.colorScheme.onPrimary,
          //           ),
          //         ),
          //       ),
          //     );
          //   },
          // ),
        ][_pageIndex],
      ),
    );
  }
}
