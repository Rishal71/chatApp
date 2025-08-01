import 'dart:developer';

import 'package:chat_app/services/auth/auth_service.dart';
import 'package:chat_app/views/home_page.dart';
import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPassController = TextEditingController();
  bool isLoadding = false;

  Future<void> register({
  required String email,
  required String password,
  required String name,
  required BuildContext context,
}) async {

  if (email.isEmpty || password.isEmpty || name.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All fields are required')),
    );
    return;
  }

  try {
    final (userCredential, error) = await _authService.signUp(
      email: email,
      password: password,
      name: name,
    );

  
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Registration failed: $error')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration successful')),
    );

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  } catch (e) {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Something went wrong!')),
    );
  }
}


  Future<void> signIn({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    try {
      isLoadding = true;
      notifyListeners();
     await Future.delayed(Duration(seconds: 4));
      var (user,error) = await _authService.signIn(email: email, password: password);
      if(error != null){
       
              ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      }else{
              ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registration successful')));
        
      }
       isLoadding = false;
      notifyListeners();
      
    } catch (e) {
      log('error');
      throw Exception(e);
    }
  }

   singupWithGoogle() {
    return _authService.signInWithGoogole();
  }
}
