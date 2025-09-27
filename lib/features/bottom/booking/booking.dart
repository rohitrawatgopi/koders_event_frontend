import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student/features/bottom/booking/book.contoller.dart';

class BookingScreen extends StatelessWidget {
  final BookingController _controller = Get.put(BookingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Booked Events"),
        actions: [
          ElevatedButton(
            onPressed: () {
              _controller.fetchBookedEvents();
            },
            child: Text("Reload"),
          ),
        ],
      ),
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_controller.bookedEvents.isEmpty) {
          return const Center(child: Text("No booked events found."));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: _controller.bookedEvents.length,
          itemBuilder: (context, index) {
            final event = _controller.bookedEvents[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      event.description,
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Date: ${event.formattedDate}"),
                        Text("Time: ${event.time}"),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Available Seats: ${event.availableSeats}/${event.capacity}",
                      style: const TextStyle(color: Colors.green),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Get.defaultDialog(
                              title: "Cancel Ticket",
                              middleText:
                                  "Are you sure you want to cancel this ticket?",
                              textConfirm: "Yes",
                              textCancel: "No",
                              confirmTextColor: Colors.white,
                              onConfirm: () {
                                _controller.cancelBooking(event.id);
                                // Call your cancel ticket function here

                                Get.back(); // close dialog
                              },
                              onCancel: () {
                                Get.back(); // close dialog
                              },
                              barrierDismissible: false,
                            );
                          },
                          child: Icon(Icons.delete),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: event.status == 'Upcoming'
                                ? Colors.green
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            event.status,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
