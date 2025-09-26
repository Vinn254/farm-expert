import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/hive_services.dart';
import 'services/auth_service.dart';
import 'crop_info.dart';
import 'utils/app_theme.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await HiveService.init();

  // Initialize crop data
  await CropData.initializeCropData();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: MaterialApp(
        title: 'Ukulima Expert',
        theme: AppTheme.lightTheme,
        home: const AuthWrapper(),
        routes: {
          '/login': (context) => const LoginPage(),
          '/home': (context) => const HomePage(),
        },
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    if (authProvider.isLoggedIn) {
      return const HomePage();
    } else {
      return const LoginPage();
    }
  }
}

class AuthProvider extends ChangeNotifier {
  bool get isLoggedIn => AuthService.currentUser != null;

  void login() {
    notifyListeners();
  }

  void logout() {
    AuthService.logout();
    notifyListeners();
  }
}
