import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student/models/event.dart';
import 'package:student/network/api_client.dart';

class BookingController extends GetxController {
  final DioClient _dioClient = DioClient();

  RxBool isLoading = false.obs;
  RxList<EventModel> bookedEvents = <EventModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchBookedEvents();
  }

  Future<void> fetchBookedEvents() async {
    isLoading.value = true;
    try {
      final response = await _dioClient.get("/api/booking/");

      isLoading.value = false;

      if (response.statusCode == 200) {
        final List data = response.data["bookings"];
        bookedEvents.value = data.map((e) => EventModel.fromJson(e)).toList();
      } else {
        Get.snackbar(
          "Error",
          "Failed to fetch booked events: ${response.statusCode}",
          backgroundColor: Colors.red.shade400,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
    }
  }

  Future<void> cancelBooking(String eventId) async {
    isLoading.value = true;

    try {
      final response = await _dioClient.delete("/api/booking/$eventId");

      isLoading.value = false;

      if (response.statusCode == 200) {
        Get.snackbar(
          "✅ Success",
          "Booking canceled successfully",
          backgroundColor: Colors.green.shade400,
          colorText: Colors.white,
        );
        // Refresh booked events after cancel
        await fetchBookedEvents();
      } else {
        Get.snackbar(
          "",
          "${response.data}",
          backgroundColor: Colors.red.shade400,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "❌ Error",
        e.toString(),
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
    }
  }
}
