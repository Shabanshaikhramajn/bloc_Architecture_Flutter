import 'package:bloc_practise/data/data_sources/user_remote_data_source.dart';
import 'package:bloc_practise/domain/entities/user.dart';
import 'package:bloc_practise/domain/repositories/user_repositories.dart';

class UserRepositoriesImpl implements UserRepositories {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoriesImpl(this.remoteDataSource);

  @override
  Future<List<User>> getUsers() async {
    return await remoteDataSource.fetchUsers();
  }
}
