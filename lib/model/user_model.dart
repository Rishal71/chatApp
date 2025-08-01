class UserModel {
  String? uid;
  String? email;
  String? name;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
  });

  factory UserModel.fromFirebase(Map<String,dynamic> data){
    return UserModel(
      uid: data['uid'],
      email: data['email'],
      name: data['name'],
      );
  }

  Map<String, dynamic> toFirebase() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
    };
  }
}