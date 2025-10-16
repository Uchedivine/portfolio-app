import 'package:flutter/material.dart';
import 'package:portfolio_app/home_page.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_app/theme_notifier.dart'; 

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeNotifier(), // uses your new fun themes
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, theme, child) {
        return MaterialApp(
          title: 'My Portfolio',
          theme: theme.getTheme, // pulls from the ThemeNotifier
          home: const HomePage(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
