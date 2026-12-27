import 'package:app_3_new/screens/chat_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../widgets/field_widget.dart';
import '../../widgets/my_button.dart';

import 'package:firebase_auth/firebase_auth.dart';

class RegistrationScreen extends StatefulWidget {
  static const String route = "registration_screen";
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _auth = FirebaseAuth.instance;

  late String email;
  late String password;
  bool isLoading = false;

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
              FieldWidget(
                keyboardType: TextInputType.emailAddress,
                hintText: "enter Your Email",
                onChanged: (value) => {email = value},
              ),
              SizedBox(height: 8),
              FieldWidget(
                keyboardType: TextInputType.emailAddress,
                hintText: "enter Your Password",
                onChanged: (value) => {password = value},
                obscureText: true,
              ),
              SizedBox(height: 10),
              isLoading
                  ? Center(child: CircularProgressIndicator())
                  : MyButton(
                      text: "Register",
                      onPressed: () async {
                        setState(() {
                          isLoading = true;
                        });
                        try {
                          await _auth.createUserWithEmailAndPassword(
                            email: email,
                            password: password,
                          );
                          // التأكد من ان الصفحة موجودة ام لا
                          if (!context.mounted) return;
                          (Navigator.pushNamed(context, ChatScreen.route));
                        } catch (e) {
                          debugPrint(e.toString());
                        } finally {
                          if (mounted) {
                            setState(() {
                              isLoading = false;
                            });
                          }
                        }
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
