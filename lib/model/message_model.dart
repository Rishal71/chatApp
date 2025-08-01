import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class MessageModel {
  final String senderID;
  final String senderEmail;
  final String receiverID;
  final String message;
  final Timestamp timestamp;

  MessageModel({
    required this.senderID,
    required this.senderEmail,
    required this.receiverID,
    required this.message,
    required this.timestamp
  });

  Map<String,dynamic>toFirebase(){
    return {
      'senderID': senderID,
      'senderEmail':senderEmail,
      'receiverID':receiverID,
      'message':message,
      'timestamp':timestamp,

    };
  }
  
  factory MessageModel.fromFirebase(Map<String,dynamic> data){
    return MessageModel(
      senderID: data['senderID'],
      senderEmail: data['senderEmail'],
      receiverID: data['receiverID'],
      message: data['message'],
      timestamp: data['timestamp']
      );
  }
}