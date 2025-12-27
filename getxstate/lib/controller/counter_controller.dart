import 'package:get/get.dart';
import 'package:getxstate/models/counter_model.dart';

class CounterController extends GetxController {
  var counter = CounterModel(count: 0).obs;
  void inc() {
    counter.update((model) {
      model?.count++;
    });
  }

  void dec() {
    counter.update((model) {
      model?.count--;
    });
  }

  void reset() {
    counter.update((model) {
      model?.count = 0;
    });
  }
}
