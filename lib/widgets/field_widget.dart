import 'package:material_ui/material_ui.dart';

class Field extends StatelessWidget {
  const Field({
    super.key,
    this.obscureText = false,
    required this.hintText,
    required this.onChanged,
    this.inputBorder = true,
  });
  final bool obscureText;
  final bool inputBorder;
  final String hintText;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.emailAddress,
      textAlign: TextAlign.center,
      onChanged: onChanged,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        enabledBorder: inputBorder
            ? OutlineInputBorder(
                borderSide: BorderSide(color: Colors.orange, width: 1),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              )
            : InputBorder.none,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
    );
  }
}
// القاعدة 
// border: الشكل الاساسي الافتراضي
// enabledBorder : مفعل وغير محدد 
// focusedBorder : بعد الضغط 