import 'package:bloc_practise/domain/entities/user.dart';

abstract class UserRepositories {
  Future<List<User>> getUsers();
}
