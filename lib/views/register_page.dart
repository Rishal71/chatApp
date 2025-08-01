import 'package:chat_app/controllers/auth_controller.dart';
import 'package:chat_app/views/login_page.dart';
import 'package:chat_app/widgets/customform_field.dart';
import 'package:chat_app/widgets/gradiant_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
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
                'Create Account',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const Gap(8),
              const Text(
                'Sign up to get started!',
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
                        hintText: 'Name',
                        icon: Icons.person,
                        controller: proControo.nameController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Name is required';
                          }
                          return null;
                        },
                      ),
                      const Gap(20),

                      CustomInputField(
                        controller: proControo.emailController,
                        hintText: 'Email',
                        icon: Icons.email,
                        suffixIcon: Icons.visibility_off_outlined,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Email is required';
                          } else if (!value.contains('@')) {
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
                          if (value == null || value.isEmpty) {
                            return 'Password is required';
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const Gap(30),

                      GradientButton(
                        text: 'Sign Up',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                           
                            context.read<AuthController>().register(
                                  email: proControo.emailController.text,
                                  password: proControo.passController.text,
                                  name: proControo.nameController.text,
                                  context: context,
                                );
                          }
                        },
                      ),

                      const Gap(30),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Already have an account? ', style: TextStyle(color: Colors.grey.shade600)),
                          TextButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
                            },
                            child: const Text(
                              'Sign In',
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
