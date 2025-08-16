import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/auth_screen.dart';
import 'screens/dashboard_screen.dart';
import 'services/auth_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthService()..initialize(),
      child: MaterialApp(
        title: 'Flutter Auth App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6750A4),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: Consumer<AuthService>(
          builder: (context, authService, child) {
            print(
              'Main app: isLoading=${authService.isLoading}, isAuthenticated=${authService.isAuthenticated}',
            );
            if (authService.isLoading) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            return authService.isAuthenticated
                ? const DashboardScreen()
                : const AuthScreen();
          },
        ),
      ),
    );
  }
}
