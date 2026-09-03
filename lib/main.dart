import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bezier_curves/pages/home.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xEF1E1E1E),
      systemNavigationBarColor: Color(0xEF1E1E1E),
    ),
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Калкулатор за криви на Безие',
      theme: ThemeData(fontFamily: 'JetBrainsMono'),
      home: HomePage(),
    );
  }
}
