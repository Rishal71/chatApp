import 'package:chat_app/controllers/auth_controller.dart';
import 'package:chat_app/services/auth/auth_service.dart';
import 'package:chat_app/views/register_page.dart';
import 'package:chat_app/widgets/customform_field.dart';
import 'package:chat_app/widgets/divider.dart';
import 'package:chat_app/widgets/gradiant_button.dart';
import 'package:chat_app/widgets/social_icon.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  


  @override
  Widget build(BuildContext context) {
    AuthService authService = AuthService();
    final proControo = Provider.of<AuthController>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.purple.shade50, Colors.white],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Gap(20),
              const Text(
                'Login Account',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const Gap(8),
              const Text(
                'Sign in to get started!',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const Gap(40),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomInputField(
                        controller: proControo.loginEmailController,
                        hintText: 'Email',
                        icon: Icons.email,
                        suffixIcon: Icons.email_outlined,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Email is required';
                          } else if (!value.trim().contains('@gmail.com')) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const Gap(20),
                      CustomInputField(
                        controller: proControo.passController,
                        hintText: 'Password',
                        icon: Icons.lock_outline_rounded,
                        isPassword: true,
                        suffixIcon: Icons.visibility_off_outlined,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Password is required';
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const Gap(30),

                      Consumer<AuthController>(
                        builder: (context, value, child) => 
                        value.isLoadding ? CircularProgressIndicator() : GradientButton(
                          text: 'Sign In',
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                             
                              context.read<AuthController>().signIn(
                                    email: proControo.loginEmailController.text,
                                    password: proControo.passController.text,
                                    context: context,
                                  );
                                   proControo.loginEmailController.clear();
                              proControo.passController.clear();
                            }
                          },
                        ),
                      ),

                      const Gap(20),
                      const OrDivider(),
                      const Gap(20),
                      const SocialIconsRow(), 
                      const Gap(30),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account? ',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterPage()));
                            },
                            child: const Text(
                              'Sign Up',
                              style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
