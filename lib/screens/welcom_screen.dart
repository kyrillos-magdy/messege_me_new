import 'package:material_ui/material_ui.dart';
import '../../widgets/my_button.dart';
import 'registration.dart';
import 'sign_in_screen.dart';

class WelcomScreen extends StatefulWidget {
  static const String route = 'welcom_screen';
  // static اي ان المتغير تابع للكلاس مباشرة بدون الحاجة الى اوبجيكت
  // const لا يمكن تعديلة لان المتغير ثابت اثناء الكومبايلنج

  const WelcomScreen({super.key});

  @override
  State<WelcomScreen> createState() => _WelcomScreenState();
}

class _WelcomScreenState extends State<WelcomScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                SizedBox(
                  height: 180,
                  child: Image.asset("assets/images/logo.png"),
                ),
                Text(
                  "MessageMe",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: Color(0xff2e386b),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            MyButton(
              color: Colors.yellow[900]!,
              text: "SIGN IN",
              onPressed: () {
                Navigator.pushNamed(context, SignInScreen.route);
              },
            ),
            MyButton(
              color: Colors.blue[800]!,
              text: "REGISTER",
              onPressed: () {
                Navigator.pushNamed(context, RegistrationScreen.route);
              },
            ),
          ],
        ),
      ),
    );
  }
}
