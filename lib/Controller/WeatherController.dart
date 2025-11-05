// weather_controller.dart
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:weatherappzero/Models/Weather_model.dart';
import 'package:weatherappzero/Servicess/Api_service.dart';

class WeatherController extends GetxController {
  final ApiService apiService = ApiService();
  final TextEditingController textFieldController = TextEditingController();

  var searchText = "auto:ip".obs;
  var isLoading = false.obs;
  var weatherModel = Rxn<WeatherModel>();
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchWeather();
  }

  Future<void> fetchWeather() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final data = await apiService.getweatherData(searchText.value);
      weatherModel.value = data;
    } catch (e) {
      errorMessage.value = 'Error occurred: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  void searchLocation(String location) {
    if (location.isNotEmpty) {
      searchText.value = location;
      fetchWeather();
    }
  }

  void useCurrentLocation() {
    searchText.value = "auto:ip";
    fetchWeather();
  }

  void showSearchDialog(BuildContext context) {
    textFieldController.clear();
    Get.dialog(
      AlertDialog(
        title: Text("Search Location"),
        content: TextField(
          controller: textFieldController,
          decoration: InputDecoration(
            hintText: "Search by city, zip, lat, long",
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Get.back(),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (textFieldController.text.isNotEmpty) {
                searchLocation(textFieldController.text);
                Get.back();
              }
            },
            child: Text("Ok"),
          ),
        ],
      ),
    );
  }

  @override
  void onClose() {
    textFieldController.dispose();
    super.onClose();
  }
}
