import 'package:get/get.dart';
import 'package:student/features/bottom/1home/ui/home.dart';
import 'package:student/features/bottom/4profile/ui/profile.dart';
import 'package:student/features/bottom/booking/booking.dart';

class BottomController extends GetxController {
  RxInt index = 0.obs;
  void changeIndex(int ind) {
    index.value = ind;
  }

  final pages = [HomeScreen(), BookingScreen(), ProfileScreen()];
}
