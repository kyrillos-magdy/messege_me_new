
import 'package:material_ui/material_ui.dart';

import '../../widgets/field_widget.dart';
import '../../widgets/my_button.dart';

class RegistrationScreen extends StatefulWidget {
  static const String route = "registration_screen";
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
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
                text: "Register",
                onPressed: () {
                  Navigator.pushNamed(context, RegistrationScreen.route);
                },
                color: Colors.blue[800]!,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
