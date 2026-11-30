import 'package:stacked/stacked.dart';

class CounterViewModel extends BaseViewModel {
  int count = 0;
  void Increment() {
    count++;
    notifyListeners();
  }
}
