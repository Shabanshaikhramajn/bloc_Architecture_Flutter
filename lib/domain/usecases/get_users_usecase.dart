import 'package:bloc_practise/domain/entities/user.dart';
import 'package:bloc_practise/domain/repositories/user_repositories.dart';

class GetUsersUsecase {
  final UserRepositories userRepositories;
  GetUsersUsecase(this.userRepositories);

  Future<List<User>> call() {
    return userRepositories.getUsers();
  }
}
