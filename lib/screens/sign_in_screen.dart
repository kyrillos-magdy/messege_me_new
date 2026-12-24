

import 'package:material_ui/material_ui.dart';

import '../../widgets/field_widget.dart';
import '../../widgets/my_button.dart';
import 'chat_screen.dart';

class SignInScreen extends StatefulWidget {
  static const String route = "Sign_Screen";
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 180,
                child: Image.asset("assets/images/logo.png"),
              ),
              SizedBox(height: 50),
              Field(hintText: "enter Your Email", onChanged: (value) => {}),
              SizedBox(height: 8),
              Field(
                hintText: "enter Your Password",
                onChanged: (value) => {},
                obscureText: true,
              ),
              SizedBox(height: 10),
              MyButton(
                text: "SignIn",
                onPressed: () {
                  Navigator.pushNamed(context, ChatScreen.route);
                },
                color: Colors.yellow[900]!,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
