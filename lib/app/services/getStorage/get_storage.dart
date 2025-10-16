import 'package:get_storage/get_storage.dart';

class StorageService {
  final _box = GetStorage();

  // 🔹 Keys ek jagah define karo (avoid typo)
  static const String userTokenKey = "token";

  static const String warehouseId = "warehouseId";

  static const String otp = "otp";
  static const String paid = "paid";
  static const String orderId = "orderId";

  // ✅ Write
  Future<void> saveUserToken(String token) async {
    await _box.write(userTokenKey, token);
  }

  Future<void> saveWarehouseId(String token) async {
    await _box.write(warehouseId, token);
  }

  Future<void> saveOTP(String otpData) async {
    await _box.write(otp, otpData);
  }

  Future<void> savePaid(bool status) async {
    await _box.write(paid, status);
  }

  Future<void> saveOrderId(String order) async {
    await _box.write(orderId, order);
  }

  // ✅ Read
  String? getUserToken() => _box.read(userTokenKey);

  String? getWarehouseId() => _box.read(warehouseId);

  String? getOTP() => _box.read(otp);
  bool? getPaidStatus() => _box.read(paid);
  String? getOrderId() => _box.read(orderId);

  // ✅ Remove / Clear
  Future<void> clearUserToken() async {
    await _box.remove(userTokenKey);
  }

  Future<void> clearOTP() async {
    await _box.remove(otp);
  }

  Future<void> clearWarehouseId() async {
    await _box.remove(warehouseId);
  }

  Future<void> clearPaidStatus() async {
    await _box.remove(paid);
  }

  Future<void> clearOrderId() async {
    await _box.remove(orderId);
  }
}
