import 'package:get/get.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  final count = 0.obs;

  // Observable variables for dashboard data
  // These will automatically rebuild widgets that are listening to them
  var activeDeliveryAgents = '8/10'.obs;
  var activeVans = '4/7'.obs;
  var storesVisitedToday = 73.obs;
  var totalRevenueToday = '94,562'.obs;
  var totalRevenueMonth = '263612'.obs;
  var lowStockItems = 5.obs;
  var totalStores = 877.obs;
  var totalInventory = '579 CB'.obs;

  // Example data for charts (dummy data for now)
  var averageStoreTimeData = <double>[5.0, 3.0, 4.5, 2.5, 6.0, 3.5, 5.5].obs;
  var monthlyOrdersData = <double>[1500, 1800, 1200, 2000, 1600, 2200, 1900].obs;
  var monthlySalesTrendData = <double>[100, 120, 90, 150, 130, 160, 140].obs;
  var categoryDistributionData = <double>[40, 30, 20, 10].obs; // For Snacks, Drinks, Food, Other

  // Observable list for delivery agents status
  var deliveryAgentsStatus = <Map<String, dynamic>>[
    {'name': 'Rahul Singh', 'status': 'Active', 'time': '12:30 PM'},
    {'name': 'Priya Kumar', 'status': 'Inactive', 'time': '09:00 AM'},
    {'name': 'Ajay Joshi', 'status': 'Active', 'time': '11:45 AM'},
    {'name': 'Sanjay Mara', 'status': 'Active', 'time': '01:00 PM'},
  ].obs;


  @override
  void onInit() {
    super.onInit();
    // This method is called after the controller is initialized.
    // Perfect place to fetch initial data from your backend.
    fetchDashboardData();
  }

  // Method to simulate fetching data from a backend
  void fetchDashboardData() async {
    // Simulate a network delay
    await Future.delayed(const Duration(seconds: 2));

    // In a real application, you would make an HTTP request here:
    // try {
    //   final response = await http.get(Uri.parse('YOUR_BACKEND_API_URL/dashboard'));
    //   if (response.statusCode == 200) {
    //     final data = json.decode(response.body);
    //     // Update observable variables with fetched data
    //     activeDeliveryAgents.value = data['activeDeliveryAgents'];
    //     activeVans.value = data['activeVans'];
    //     storesVisitedToday.value = data['storesVisitedToday'];
    //     // ... and so on for all other data points
    //     deliveryAgentsStatus.value = List<Map<String, dynamic>>.from(data['deliveryAgentsStatus']);
    //     // For charts, you might parse the data and update the respective RxList<double>
    //   } else {
    //     Get.snackbar('Error', 'Failed to fetch dashboard data');
    //   }
    // } catch (e) {
    //   Get.snackbar('Error', 'An error occurred: $e');
    // }

    // For now, we'll just update with some dummy values to show reactivity
    // activeDeliveryAgents.value = '9/10';
    // storesVisitedToday.value = 80;
    // totalRevenueToday.value = '105,000';
    // lowStockItems.value = 2;
  }

  // You can add more methods here to handle specific actions,
  // like refreshing data, filtering, etc.
  void refreshData() {
    fetchDashboardData();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
