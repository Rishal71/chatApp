import 'package:chat_app/model/message_model.dart';
import 'package:chat_app/model/user_model.dart';
import 'package:chat_app/services/auth/auth_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FirebaseController extends ChangeNotifier{
  
  List<UserModel> users = [];
  List<MessageModel> messages = [];
  List<UserModel> searchUsers = [];

  AuthService service = AuthService();
  List<UserModel> getAllUsers(){
    service.firestore.collection('user').snapshots().listen((user){
      users = user.docs.map((doc)=>UserModel.fromFirebase(doc.data())).toList();
      loadUser();
      notifyListeners();
      
    });
    return users;
  }

  void getMessages(String currentUserID,String recieverID){
    List ids = [currentUserID,recieverID];
    ids.sort();
    String chatRoomID = ids.join('_');
    service.firestore.collection('chat_room').doc(chatRoomID).collection('message').orderBy('timestamp',descending: false).snapshots().listen((message){
      messages = message.docs.map((doc)=>MessageModel.fromFirebase(doc.data())).toList();
      notifyListeners();
    });
  }
  
  loadUser(){
    searchUsers = users;
    notifyListeners();

  }

 void searchUser(String query) {
  final lowerCaseQuery = query.toLowerCase();

  searchUsers = users.where((user) {
    final nameMatch = user.name?.toLowerCase().contains(lowerCaseQuery) ?? false;
    return nameMatch;
  }).toList();

  notifyListeners();
}

// Future<void>clearChat(String currentUserID,String receiverID)async{
//   List ids = [currentUserID,receiverID];
//   ids.sort();
//   String chatRoomID = ids.join('_');
//   try{
//     var snapshots = await service.firestore.collection('chat_room').doc(chatRoomID).collection('message').get();

    
//   }

// }

} 