import 'package:blink_chat/domain/entities/user_entity.dart';

abstract class FirebaseRepository {
  Future<UserEntity> createUser(String email, String name, String password);
  Future<UserEntity> loginUser(String email, String password);

}