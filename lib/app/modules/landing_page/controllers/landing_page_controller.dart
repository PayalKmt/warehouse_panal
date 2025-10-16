import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';

class LandingPageController extends GetxController {
  //TODO: Implement LandingPageController

  final count = 0.obs;

  var currentIndex = 0.obs;
  final CarouselSliderController carouselController = CarouselSliderController();

  final List<String> images = [
    'images/slider1.png',
    'images/slider2.png',
    'images/slider4.png',
    'images/slider5.png',
    'images/slider3.png'
  ];

  void updateIndex(int index, CarouselPageChangedReason reason){
    currentIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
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
