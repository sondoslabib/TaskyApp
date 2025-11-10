import 'package:flutter/material.dart';
import 'package:tasky/screens/auth/widgets/navigator_type_auth.dart';
import 'package:tasky/utils/validator.dart';
import 'package:tasky/widgets/text_form_field_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var name = TextEditingController();
  var email = TextEditingController();
  var password = TextEditingController();
  var confirmPassword = TextEditingController();
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 90),
                Text(
                  'Register',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff24252C),
                  ),
                ),
                SizedBox(height: 23),
                Text(
                  'Name',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF717174),
                  ),
                ),
                SizedBox(height: 5),
                TextFormFieldWidget(
                  controller: name,
                  validator: Validator.validateName,
                  hintText: 'Enter your name...',
                ),
                SizedBox(height: 26),
                Text(
                  'Email',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF717174),
                  ),
                ),
                SizedBox(height: 5),
                TextFormFieldWidget(
                  controller: email,
                  validator: Validator.validateEmail,
                  hintText: 'Enter email...',
                ),
                SizedBox(height: 26),
                Text(
                  'password',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF717174),
                  ),
                ),
                SizedBox(height: 5),
                TextFormFieldWidget(
                  controller: password,
                  validator: Validator.validatePassword,
                  hintText: 'Enter password...',
                  isPassword: true,
                  obscureText: true,
                ),
                SizedBox(height: 26),
                Text(
                  'confirm password',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF717174),
                  ),
                ),
                SizedBox(height: 5),
                TextFormFieldWidget(
                  controller: confirmPassword,
                  validator: Validator.validatePassword,
                  hintText: 'Enter password...',
                  isPassword: true,
                  obscureText: true,
                ),
                SizedBox(height: 70),
                MaterialButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {}
                  },
                  minWidth: double.infinity,
                  color: Color(0xff5F33E1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                  child: Text(
                    'Register',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                ),
                SizedBox(height: 70),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: NavigatorTypeAuthWidget(
        title: "Already have aacount?",
        subTittle: " Login",
        onTap: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }
}
