import 'package:material_ui/material_ui.dart';
import 'package:stacked/stacked.dart';

class LoginViewmodel extends BaseViewModel {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();

  void login() {
    if (formkey.currentState!.validate()) {
      print("Login Successfully");
    }
  }
}
