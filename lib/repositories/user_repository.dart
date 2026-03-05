
 import 'package:app5_mvvm/models/user_model.dart';

abstract class UserRepository {
  Future<List<UserModel>> fetchAllUsers();
  Future<int> fetchUserById(int id);
  Future<int> updateUser(UserModel user);
  Future<int> deleteUser(UserModel user);
  }

