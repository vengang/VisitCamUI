import 'package:flutter/material.dart';
import 'package:visit_cambodia/widget/custom_bottom_nav.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CustomBottomNav(),
    );
  }
}
