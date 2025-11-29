import 'package:blink_chat/domain/entities/user_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseDataSource {
  FirebaseDataSource._internal();

  static final FirebaseDataSource _instance = FirebaseDataSource._internal();

  factory FirebaseDataSource() => _instance;

  Future<UserEntity> registerUser(String email, String password, String name) async {
    final credential =
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await credential.user?.updateDisplayName(name);
    return UserEntity(credential.user!.uid, email, name);
  }

  Future<UserEntity> loginUser(String email, String password) async {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return UserEntity(credential.user!.uid, email, credential.user!.displayName!);
  }
}
