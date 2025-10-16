import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../models/subscriptionPlanModel.dart';

class SubscriptionPlanController extends GetxController {
  final formKey = GlobalKey<FormState>();

  var subscriptionPlan = SubscriptionPlanModel(
    planName: '',
    price: 0.0,
    billingCycle: '',
  ).obs;

  final predefinedPlans = <SubscriptionPlanModel>[
    SubscriptionPlanModel(
      planName: 'basic',
      price: 99,
      billingCycle: 'monthly',
      maxOrders: 100,
      maxUsers: 3,
      features: [
        "Up to 100 monthly orders",
        "Basic analytics",
        "Email support",
      ],
      allowedUserRoles: ['warehouseManager', 'supplier', 'deliveryAgent'],
    ),
    SubscriptionPlanModel(
      planName: 'premium',
      price: 299,
      billingCycle: 'monthly',
      maxOrders: 1000,
      maxUsers: 10,
      features: [
        "Up to 1000 monthly orders",
        "Advanced analytics",
        "Priority support",
        "API access",
      ],
      allowedUserRoles: ['warehouseManager', 'supplier', 'deliveryAgent', 'manager', 'admin'],
    ),
    SubscriptionPlanModel(
      planName: 'enterprise',
      price: 999,
      billingCycle: 'monthly',
      maxOrders: null, // unlimited
      maxUsers: null,  // unlimited
      features: [
        "Unlimited orders",
        "Premium analytics",
        "24/7 support",
        "Dedicated account manager",
        "Custom integrations",
      ],
      allowedUserRoles: ['warehouseManager', 'supplier', 'deliveryAgent', 'manager', 'admin', 'superAdmin'],
    ),
  ].obs;


  final TextEditingController priceController = TextEditingController();
  final TextEditingController promocodeController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();
  final TextEditingController maxUsersController = TextEditingController();
  final TextEditingController maxOrdersController = TextEditingController();
  final TextEditingController featuresController = TextEditingController();

  var selectedPlanName = Rx<String?>(null);
  var selectedBillingCycle = Rx<String?>(null);
  var selectedStatus = Rx<String>('pending');
  var autoRenew = Rx<bool>(true);
  var selectedUserRoles = RxList<String>(['warehouseManager', 'supplier', 'deliveryAgent']);
  var featuresList = RxList<String>([]);

  // Available options for dropdowns
  final List<String> planNameOptions = ['basic', 'premium', 'enterprise'];
  final List<String> billingCycleOptions = ['monthly', 'quarterly', 'yearly'];
  final List<String> statusOptions = ['active', 'pending', 'suspended', 'canceled'];
  final List<String> userRoleOptions = [
    'warehouseManager',
    'supplier',
    'deliveryAgent',
    'admin',
    'manager',
    'user'
  ];

  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
  }

  void _initializeControllers() {
    priceController.text = subscriptionPlan.value.price.toString();
    promocodeController.text = subscriptionPlan.value.promocode ?? '';
    maxUsersController.text = subscriptionPlan.value.maxUsers?.toString() ?? '';
    maxOrdersController.text = subscriptionPlan.value.maxOrders?.toString() ?? '';

    selectedPlanName.value = subscriptionPlan.value.planName.isEmpty ? null : subscriptionPlan.value.planName;
    selectedBillingCycle.value = subscriptionPlan.value.billingCycle.isEmpty ? null : subscriptionPlan.value.billingCycle;
    selectedStatus.value = subscriptionPlan.value.status;
    autoRenew.value = subscriptionPlan.value.autoRenew;
    featuresList.value = List.from(subscriptionPlan.value.features);
    selectedUserRoles.value = List.from(subscriptionPlan.value.allowedUserRoles);

    if (subscriptionPlan.value.startDate != null) {
      startDateController.text = DateFormat('yyyy-MM-dd').format(subscriptionPlan.value.startDate!);
    }
    if (subscriptionPlan.value.endDate != null) {
      endDateController.text = DateFormat('yyyy-MM-dd').format(subscriptionPlan.value.endDate!);
    }
  }

  @override
  void onClose() {
    priceController.dispose();
    promocodeController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    maxUsersController.dispose();
    maxOrdersController.dispose();
    featuresController.dispose();
    super.onClose();
  }

  void onPlanSelected(String? planName) {
    if (planName == null) return;

    final plan = predefinedPlans.firstWhere((p) => p.planName == planName, orElse: () => predefinedPlans[0]);
    selectedPlanName.value = plan.planName;

    priceController.text = plan.price.toString();
    maxUsersController.text = plan.maxUsers?.toString() ?? 'unlimited';
    maxOrdersController.text = plan.maxOrders?.toString() ?? 'unlimited';
    featuresList.assignAll(plan.features);
    selectedUserRoles.assignAll(plan.allowedUserRoles);

    // Optionally, billing cycle fixed for predefined plan
    selectedBillingCycle.value = plan.billingCycle;
  }


  bool validateAndSave() {
    if (formKey.currentState?.validate() ?? false) {
      formKey.currentState?.save();
      updateSubscriptionPlan();
      return true;
    }
    return false;
  }

  void updateSubscriptionPlan() {
    subscriptionPlan.update((val) {
      if (val != null) {
        val.planName = selectedPlanName.value ?? '';
        val.price = double.tryParse(priceController.text) ?? 0.0;
        val.billingCycle = selectedBillingCycle.value ?? '';
        val.promocode = promocodeController.text.isEmpty ? null : promocodeController.text;
        val.maxUsers = maxUsersController.text.isEmpty ? null : int.tryParse(maxUsersController.text);
        val.maxOrders = maxOrdersController.text.isEmpty ? null : int.tryParse(maxOrdersController.text);
        val.features = List.from(featuresList);
        val.status = selectedStatus.value;
        val.autoRenew = autoRenew.value;
        val.allowedUserRoles = List.from(selectedUserRoles);
        // Dates are handled by pickers directly updating the model
      }
    });
  }

  Future<void> pickDate(BuildContext context, bool isStartDate) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) {
      if (isStartDate) {
        subscriptionPlan.update((val) => val?.startDate = pickedDate);
        startDateController.text = DateFormat('yyyy-MM-dd').format(pickedDate);
      } else {
        subscriptionPlan.update((val) => val?.endDate = pickedDate);
        endDateController.text = DateFormat('yyyy-MM-dd').format(pickedDate);
      }
    }
  }

  // Feature management methods
  void addFeature() {
    if (featuresController.text.trim().isNotEmpty) {
      featuresList.add(featuresController.text.trim());
      featuresController.clear();
      updateSubscriptionPlan();
    }
  }

  void removeFeature(int index) {
    featuresList.removeAt(index);
    updateSubscriptionPlan();
  }

  void clearFeatures() {
    featuresList.clear();
    updateSubscriptionPlan();
  }

  // User role management methods
  void toggleUserRole(String role) {
    if (selectedUserRoles.contains(role)) {
      selectedUserRoles.remove(role);
    } else {
      selectedUserRoles.add(role);
    }
    updateSubscriptionPlan();
  }

  void selectAllUserRoles() {
    selectedUserRoles.assignAll(userRoleOptions);
    updateSubscriptionPlan();
  }

  void clearUserRoles() {
    selectedUserRoles.clear();
    updateSubscriptionPlan();
  }

  // Validation methods
  String? validatePlanName(String? value) {
    if (selectedPlanName.value == null) {
      return 'Please select a plan name';
    }
    return null;
  }

  String? validateBillingCycle(String? value) {
    if (selectedBillingCycle.value == null) {
      return 'Please select a billing cycle';
    }
    return null;
  }

  String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Price is required';
    }
    final price = double.tryParse(value);
    if (price == null) {
      return 'Please enter a valid number';
    }
    if (price < 0) {
      return 'Price must be a non-negative number';
    }
    return null;
  }

  String? validateMaxUsers(String? value) {
    if (value != null && value.isNotEmpty) {
      final maxUsers = int.tryParse(value);
      if (maxUsers == null) {
        return 'Please enter a valid number';
      }
      if (maxUsers < 1) {
        return 'Must have at least 1 user';
      }
    }
    return null;
  }

  String? validateMaxOrders(String? value) {
    if (value != null && value.isNotEmpty) {
      final maxOrders = int.tryParse(value);
      if (maxOrders == null) {
        return 'Please enter a valid number';
      }
      if (maxOrders < 0) {
        return 'Cannot be negative';
      }
    }
    return null;
  }

  // Helper methods
  void resetForm() {
    subscriptionPlan.value = SubscriptionPlanModel(
      planName: '',
      price: 0.0,
      billingCycle: '',
    );
    _initializeControllers();
    featuresList.clear();
    selectedUserRoles.assignAll(['warehouseManager', 'supplier', 'deliveryAgent']);
  }

  void loadSubscriptionPlan(SubscriptionPlanModel plan) {
    subscriptionPlan.value = plan;
    _initializeControllers();
  }

  // Getters for convenience
  bool get isActive => subscriptionPlan.value.isActive;
  bool get isExpired => subscriptionPlan.value.isExpired;
  int get totalAllowedUsers => subscriptionPlan.value.totalAllowedUsers;
}