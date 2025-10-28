import '../../../../core/infrastructure/local/secure_storage_facade.dart';
import '../../../../core/infrastructure/local/shared_prefs_facade.dart';

class AuthLocalDataSource {
  final SharedPrefsFacade _sharedPrefs;
  final SecureStorageFacade _secureStorage;

  AuthLocalDataSource({
    required SharedPrefsFacade sharedPrefsFacade,
    required SecureStorageFacade secureStorageFacade,
  }) : _sharedPrefs = sharedPrefsFacade,
       _secureStorage = secureStorageFacade;

  Future<void> saveUserData(Map<String, dynamic> userJson) {
    return _sharedPrefs.setData('user', userJson);
  }

  Future<void> saveToken(String token) {
    return _secureStorage.write('token', token);
  }

  Future<String?> getToken() {
    return _secureStorage.read('token');
  }

  Future<void> deleteToken() {
    return _secureStorage.delete('token');
  }
}
