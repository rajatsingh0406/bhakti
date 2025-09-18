import 'package:bhakti_bhav/src/data/model/user/user_data.dart';
import 'package:bhakti_bhav/src/data/model/user/vendor_model.dart';

class LoginResult {
  final bool isSuccess;
  final UserData? userData; // Only username and serviceToken
  final Vendor? vendor; // All vendor details
  final String? errorMessage;

  LoginResult.success(this.userData, this.vendor)
    : isSuccess = true,
      errorMessage = null;

  LoginResult.failure(this.errorMessage)
    : isSuccess = false,
      userData = null,
      vendor = null;
}