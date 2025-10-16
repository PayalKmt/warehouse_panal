class ApiConfig{
  static const String baseUrl = 'http://127.0.0.1:5001/sales-yatra/us-central1/app/api';

//   vehicle related urls
  static const String createVehicle = '$baseUrl/create/vehicle';
  static const String getVehicle = '$baseUrl/get/vehicle';
  static const String getVehicles = '$baseUrl/get/allVehicles';
  static const String updateVehicle = '$baseUrl/update/vehicleDetail';
  static const String updateVehicleLocation = '$baseUrl/update/vehicleLocation';
  static const String assignToAgent = '$baseUrl/assignVehicle';
  static const String deleteVehicle = '$baseUrl/delete/vehicle';

//   warehouse users related urls
  static const String createWarehouseUser = '$baseUrl/create/warehouseUser';
  static const String getWarehouseUsers = '$baseUrl/get/warehouseUsers';
  static const String getWarehouseUser = '$baseUrl/get/warehouseUser';
  static const String updateWarehouseUser = '$baseUrl/update/warehouseUser';
  static const String deleteWarehouseUser = '$baseUrl/delete/warehouseUser';

//   promoCode related urls
  static const String createPromoCode = '$baseUrl/create/promoCode';
  static const String getPromoCodes = '$baseUrl/get/promoCodes';
  static const String validatePromoCode = '$baseUrl/validate/promoCode';
  static const String incrementUsage = '$baseUrl/increment/promoCodeUsage';
  static const String updatePromoCode = '$baseUrl/update/promoCode';
  static const String assignToProduct = '$baseUrl/promoCode/assignToProduct';
  static const String unassignToProduct = '$baseUrl/promoCode/unassignFromProduct';
  static const String deletePromoCode = '$baseUrl/delete/promoCode';

//   product Related urls
  static const String createProduct = '$baseUrl/create/product';
  static const String getProducts = '$baseUrl/get/allProducts';
  static const String updateProduct = '$baseUrl/update/product';
  static const String deleteProduct = '$baseUrl/delete/product';

//   orders Related urls
  static const String createOrder = '$baseUrl/create/order';
  static const String getOrdersByWarehouse = '$baseUrl/order/byWarehouse';
  static const String getOrdersByStore = '$baseUrl/get/order/byStore';
  static const String updateOrderStatus = '$baseUrl/update/orderStatus';
  static const String assignToDeliveryAgent = '$baseUrl/assign-order-to-agent';


//   warehouse profile related urls
  static const String warehouseAuth = '$baseUrl/warehouse/exists';
  static const String otpTokenGeneration = '$baseUrl/otp/token';
  static const String getWarehouseProfile = '$baseUrl/warehouseInfo';
  static const String updateSubscriptionPlan = '$baseUrl/update/subscription';
  static const String getAvailablePlans = '$baseUrl/get/availablePlans';
}
