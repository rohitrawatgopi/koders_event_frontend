import 'package:get/get.dart';
import 'package:student/models/event.dart';
import 'package:student/network/api_client.dart';

class SearchControllerHome extends GetxController {
  final DioClient _dioClient = DioClient();

  var events = <EventModel>[].obs;
  var isLoading = false.obs;

  void searchEvents(String query) async {
    if (query.isEmpty) {
      events.clear();
      return;
    }

    isLoading.value = true;
    try {
      print(query);
      final response = await _dioClient.get("/api/event/search/$query");
      final data = response.data['events'] as List;
      events.value = data.map((e) => EventModel.fromJson(e)).toList();
    } catch (e) {
      events.clear();
    } finally {
      isLoading.value = false;
    }
  }
}
