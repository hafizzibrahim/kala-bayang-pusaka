import 'package:get/get.dart';

class GameUIController extends GetxController {
  RxInt currentHp = 100.obs;

  void takeDamage(int amount) {
    currentHp.value -= amount;
    if (currentHp.value < 0) {
      currentHp.value = 0;
    }
  }
}
