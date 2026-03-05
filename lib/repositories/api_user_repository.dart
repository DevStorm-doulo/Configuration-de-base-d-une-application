import 'package:app5_mvvm/config/app_logger.dart';
import 'package:app5_mvvm/core/services/api_service.dart';
import 'package:app5_mvvm/dtos/user_dto.dart';
import 'package:app5_mvvm/models/user_model.dart';
import 'package:app5_mvvm/repositories/user_repository.dart';

class ApiUserRepository implements UserRepository {
  static const String _prefixLog = "[ApiUserRepository]";

  @override
  Future<int> deleteUser(UserModel user) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async {
    try {
      final List<UserDto> userDtos = await ApiService.getUsers();
      AppLogger.info("$_prefixLog => liste de dto recuperees avec success");
      //2. Retourner la liste de dto en model
      final List<UserModel> users = userDtos.map((e) {
        return UserModel(
          identifiantUser: e.id,
          nomCompletUser: e.fullName,
          emailUser: e.email,
          entrepriseUser: e.entreprise,
        );
      }).toList();
      AppLogger.info("$_prefixLog => utilisateurs recuperes avec success");
      //3. Retourner la liste de model
      return users;
    } catch (e) {
      AppLogger.erreur(
        "$_prefixLog =>lors de la recuperation des utilisateurs => ${e.toString()}",
      );
      rethrow;
    }
  }

  @override
  Future<int> fetchUserById(int id) {
    // TODO: implement fetchUserById
    throw UnimplementedError();
  }

  @override
  Future<int> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}
