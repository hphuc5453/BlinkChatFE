import 'package:blink_chat/data/data_sources/firebase_data_source.dart';
import 'package:blink_chat/domain/entities/user_entity.dart';

import '../../domain/repositories/firebase_repository.dart';

class FirebaseRepositoryImpl implements FirebaseRepository  {

  final FirebaseDataSource firebaseDataSource;

  FirebaseRepositoryImpl(this.firebaseDataSource);

  @override
  Future<UserEntity> createUser(String email, String name, String password) async {
    return await firebaseDataSource.registerUser(email, password, name);
  }

  Future<UserEntity> loginUser(String email, String password) async {
    return await firebaseDataSource.loginUser(email, password);
  }
}