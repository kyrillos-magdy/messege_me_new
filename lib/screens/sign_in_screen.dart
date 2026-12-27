import 'package:material_ui/material_ui.dart';

import '../../widgets/field_widget.dart';
import '../../widgets/my_button.dart';
import 'chat_screen.dart';

import 'package:firebase_auth/firebase_auth.dart';

class SignInScreen extends StatefulWidget {
  static const String route = "Sign_Screen";
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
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
                      text: "SignIn",
                      onPressed: () async {
                        setState(() {
                          isLoading = true;
                        });
                        try {
                          await _auth.signInWithEmailAndPassword(
                            email: email,
                            password: password,
                          );
                          if (!context.mounted) return;
                          // عشان لو مستخدم عيلق طلب دخول و قفل الاب قبل ما النتيجة تيجي
                          Navigator.pushNamed(context, ChatScreen.route);
                        } catch (e) {
                          debugPrint(e.toString());
                        } finally {
                          setState(() {
                            isLoading = false;
                          });
                        }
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
