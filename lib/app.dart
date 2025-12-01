import 'package:flutter/material.dart';
import 'routes.dart';
import 'theme.dart';

class TopograLoanApp extends StatelessWidget {
  const TopograLoanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TopograLoan',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      initialRoute: '/',
      routes: appRoutes,
    );
  }
}
