import 'package:flutter/material.dart';
import 'package:tasky/screens/auth/views/register_screen.dart';
import 'package:tasky/screens/auth/widgets/navigator_type_auth.dart';
import 'package:tasky/utils/validator.dart';
import 'package:tasky/widgets/text_form_field_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var email = TextEditingController();
  var password = TextEditingController();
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
                SizedBox(height: 70),
                Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff24252C),
                  ),
                ),
                SizedBox(height: 53),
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
                  hintText: 'Enter username...',
                ),
                SizedBox(height: 26),
                Text(
                  'Password',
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
                  hintText: 'Password...',
                  isPassword: true,
                  obscureText: true,
                ),
                SizedBox(height: 100),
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
                    'Login',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                ),

                //TextFormFieldWidget(controller: controller, validator: validator,hintText: 'Enter username...',)
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: NavigatorTypeAuthWidget(
        title: "Don't have an aacount?",
        subTittle: " Register",
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => RegisterScreen()));
        },
      ),
    );
  }
}
