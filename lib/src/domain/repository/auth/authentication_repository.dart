import 'package:bhakti_bhav/src/data/model/auth/login_result.dart';

abstract class AuthenticationRepository {
  Future<LoginResult> login(String username, String password);
  Future<void> logout();
}
