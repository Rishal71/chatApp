import 'dart:developer';

import 'package:chat_app/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
   final GoogleSignIn googleSignIn = GoogleSignIn();
  

  Future<(UserCredential?, String?)> signUp({
  required String email,
  required String password,
  required String name,
}) async {
  try {
    
    UserCredential userData = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    UserModel newUser = UserModel(
      uid: userData.user!.uid,
      email: email,
      name: name,
    );

    await firestore
        .collection('user')
        .doc(newUser.uid)
        .set(newUser.toFirebase());

   
    return (userData, null);
  } on FirebaseAuthException catch (e) {
  
    return (null, e.code);
  } catch (e) {
    return (null, 'unknown-error');
  }
}


  Future<(UserCredential?,String?)> signIn({required email, required password}) async {
    try{
    UserCredential userData = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return (userData,null);
    }on FirebaseAuthException catch (e){
      if(e.code == 'user-not-found'){
        log("user not found");
        return(null,"user not found");
      }else if(e.code == 'wrong-password'){
        log("wrong password");
        return(null,"wrong password");
      }
      else{
        log('error on login${e.message}');
        return(null,e.message);
      }
    }
    
    catch(e){
      throw Exception(e);
    }
  }

  signInWithGoogole() async {
    try {
      final GoogleSignInAccount? guser = await GoogleSignIn().signIn();
      final GoogleSignInAuthentication gauth = await guser!.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: gauth.accessToken,
        idToken: gauth.idToken,
      );
      UserCredential user = await auth.signInWithCredential(credential);
      User? googleuser = user.user;
      final UserModel userdata = UserModel(
        email: googleuser!.email,
        name: googleuser.displayName,
        uid: googleuser.uid,
      );
      firestore
          .collection("user")
          .doc(googleuser.uid)
          .set(userdata.toFirebase());
      return user;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

    Future<void> signOut() async {
  try {

    await auth.signOut();


    if (await googleSignIn.isSignedIn()) {
      await googleSignIn.signOut();
    }
  } catch (e) {
    throw Exception('Logout failed: $e');
  }
}
}


