import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Một lớp helper singleton để quản lý dữ liệu nhạy cảm bằng FlutterSecureStorage.
///
/// Lớp này cung cấp một cách tập trung và an toàn để lưu trữ và truy xuất
/// các thông tin quan trọng như ID người dùng và token xác thực.
class SecureCacheHelper {
  // Cài đặt Singleton
  SecureCacheHelper._privateConstructor();
  static final SecureCacheHelper _instance =
  SecureCacheHelper._privateConstructor();
  factory SecureCacheHelper() => _instance;

  final _secureStorage = const FlutterSecureStorage();

  // --- Các key private cho việc lưu trữ ---
  static const _userIdKey = 'user_id';
  static const _authTokenKey = 'auth_token';

  // --- Các phương thức public ---

  /// Đọc user ID từ bộ nhớ an toàn.
  Future<String?> getUserId() async {
    return _secureStorage.read(key: _userIdKey);
  }

  /// Ghi user ID vào bộ nhớ an toàn.
  Future<void> setUserId(String userId) async {
    await _secureStorage.write(key: _userIdKey, value: userId);
  }

  /// Đọc authentication token từ bộ nhớ an toàn.
  Future<String?> getAuthToken() async {
    return _secureStorage.read(key: _authTokenKey);
  }

  /// Ghi authentication token vào bộ nhớ an toàn.
  Future<void> setAuthToken(String token) async {
    await _secureStorage.write(key: _authTokenKey, value: token);
  }

  // --- Các phương thức chung (Generic) cho phép thao tác với key bất kỳ ---

  /// Đọc một giá trị từ bộ nhớ an toàn với một key được cung cấp.
  ///
  /// - [key]: Key của dữ liệu cần đọc.
  Future<String?> read({required String key}) async {
    return _secureStorage.read(key: key);
  }

  /// Ghi một cặp key-value vào bộ nhớ an toàn.
  ///
  /// - [key]: Key để lưu dữ liệu.
  /// - [value]: Giá trị cần lưu.
  Future<void> write({required String key, required String value}) async {
    await _secureStorage.write(key: key, value: value);
  }

  /// Xóa một giá trị từ bộ nhớ an toàn với một key được cung cấp.
  ///
  /// - [key]: Key của dữ liệu cần xóa.
  Future<void> delete({required String key}) async {
    await _secureStorage.delete(key: key);
  }

  /// Xóa tất cả dữ liệu khỏi bộ nhớ an toàn.
  /// Hữu ích cho các kịch bản đăng xuất.
  Future<void> deleteAll() async {
    await _secureStorage.deleteAll();
  }
}