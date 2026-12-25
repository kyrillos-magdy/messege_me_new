import 'package:material_ui/material_ui.dart';

import 'screens/chat_screen.dart';
import 'screens/registration.dart';
import 'screens/sign_in_screen.dart';
import 'screens/welcom_screen.dart';

import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MessageMe app',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),

      initialRoute: 'welcom_screen',
      routes: {
        WelcomScreen.route: (context) => WelcomScreen(),
        SignInScreen.route: (context) => SignInScreen(),
        RegistrationScreen.route: (context) => RegistrationScreen(),
        ChatScreen.route: (context) => ChatScreen(),
      },
    );
  }
}
