import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const FcmTokenApp());
}

class FcmTokenApp extends StatelessWidget {
  const FcmTokenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FCM Token Example',

      // 🌙 DARK THEME (Blue & Gold)
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D1117), // dark charcoal
        primaryColor: const Color(0xFF0A84FF), // blue
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A84FF),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          centerTitle: true,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            fontSize: 16,
            color: Color(0xFFFFD700), // gold
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundColor:
                MaterialStatePropertyAll(Color(0xFFFFD700)), // gold button
            foregroundColor:
                MaterialStatePropertyAll(Colors.black), // text black
          ),
        ),
      ),

      home: const TokenScreen(),
    );
  }
}

class TokenScreen extends StatefulWidget {
  const TokenScreen({super.key});

  @override
  State<TokenScreen> createState() => _TokenScreenState();
}

class _TokenScreenState extends State<TokenScreen> {
  String? _fcmToken = "Fetching token...";

  @override
  void initState() {
    super.initState();
    _getFcmToken();
  }

  Future<void> _getFcmToken() async {
    // Request notification permission
    NotificationSettings settings = await FirebaseMessaging.instance
        .requestPermission(alert: true, badge: true, sound: true);
    print('🔔 Notification permission: ${settings.authorizationStatus}');

    // Get FCM Token
    String? token = await FirebaseMessaging.instance.getToken();

    if (token != null) {
      print('✅ FCM Token: $token');
      setState(() {
        _fcmToken = token;
      });
    } else {
      print('⚠️ FCM Token is null — check Firebase setup.');
      setState(() {
        _fcmToken = "Token not available. Check Firebase setup.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Cloud Messaging Token'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SelectableText(
            _fcmToken ?? "Fetching token...",
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFFFFD700), // gold text
            ),
          ),
        ),
      ),
    );
  }
}