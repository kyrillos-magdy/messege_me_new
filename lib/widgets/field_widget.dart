import 'package:material_ui/material_ui.dart';

class FieldWidget extends StatelessWidget {
  const FieldWidget({
    super.key,
    this.obscureText = false,
    required this.hintText,
    required this.onChanged,
    this.inputBorder = true,
    this.controller,
    this.keyboardType = TextInputType.text,
  });
  final bool obscureText;
  final bool inputBorder;
  final String hintText;
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  @override
  Widget build(BuildContext context) {
    return TextField(
      autofocus: false,
      controller: controller,
      keyboardType: keyboardType,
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
        focusedBorder: inputBorder
            ? OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue, width: 2),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              )
            : InputBorder.none,
      ),
    );
  }
}
// القاعدة
// border: الشكل الاساسي الافتراضي
// enabledBorder : مفعل وغير محدد
// focusedBorder : بعد الضغط
