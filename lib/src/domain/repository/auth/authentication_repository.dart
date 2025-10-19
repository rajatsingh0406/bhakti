import 'package:bhakti_bhav/src/data/model/user/updated_user_model.dart';
import 'package:bhakti_bhav/src/data/model/user/user_model.dart';

abstract class AuthenticationRepository {
  // Future<LoginResult> login(String username, String password);
  // Future<void> logout();
  Future<Map<String, dynamic>?> generateOtp(String mobileNumber);
  Future<Map<String, dynamic>?> verifyOtp(String mobileNumber, String otp);
  Future<UserModel> getUserDetails(String token);
  Future<UpdatedUserModel> updateUserProfile(
    String token,
    Map<String, dynamic> updatedData,
  );
}
