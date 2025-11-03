import 'package:encuestas/presentation/providers/encuestas/socket_service.dart';
import 'package:encuestas/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers:   [
      ChangeNotifierProvider(create:  (_) => SocketService()),
    ],  
    child: MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (_) => HomeScreen(),
      },
    ),
    );
  }
}
