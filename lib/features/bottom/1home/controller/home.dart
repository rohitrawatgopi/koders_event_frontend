import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student/models/event.dart';
import 'package:student/network/api_client.dart';

class HomeController extends GetxController {
  final DioClient _dioClient = DioClient();

  RxBool isLoading = false.obs;
  RxList<EventModel> allEvent = <EventModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllEvents(); // Automatically fetch events when controller is initialized
  }

  /// Fetch all events
  Future<void> fetchAllEvents() async {
    isLoading.value = true;
    try {
      final response = await _dioClient.get("/api/event/");

      isLoading.value = false;

      print("📩 Response Status: ${response.statusCode}");
      print("📩 Response Data: ${response.data}");

      if (response.statusCode == 200) {
        final List data = response.data;
        allEvent.value = data.map((e) => EventModel.fromJson(e)).toList();
      } else {
        Get.snackbar(
          "❌ Error",
          "Failed to fetch events: ${response.statusCode}",
          backgroundColor: Colors.red.shade400,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      isLoading.value = false;
      print("🔥 Fetch Events Error: $e");
      Get.snackbar(
        "❌ Error",
        e.toString(),
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
    }
  }

  /// Book seat for an event
  Future<void> bookSeat(String eventId) async {
    print("📌 Booking seat for Event ID: $eventId");
    isLoading.value = true;

    try {
      final response = await _dioClient.post(
        "/api/booking",
        data: {"eventId": eventId},
      );

      isLoading.value = false;

      print("📩 Booking Response Status: ${response.statusCode}");
      print("📩 Booking Response Data: ${response.data}");

      if (response.statusCode == 201) {
        Get.snackbar(
          "✅ Success",
          "Seat booked successfully!",
          backgroundColor: Colors.green.shade400,
          colorText: Colors.white,
        );

        // Refresh events after booking
        await fetchAllEvents();
      } else {
        Get.snackbar(
          "",
          " ${response}",
          backgroundColor: Colors.red.shade400,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      isLoading.value = false;
      print("🔥 Booking Error: $e");
      Get.snackbar(
        "",
        e.toString(),
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
    }
  }
}
