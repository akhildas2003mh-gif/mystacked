import 'package:flutter/widgets.dart';
import 'package:stacked/stacked.dart';

class RegisterViewmodel extends BaseViewModel {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController confirmpasscontroller = TextEditingController();

  final page1key = GlobalKey<FormState>();
  final page2key = GlobalKey<FormState>();
  final page3key = GlobalKey<FormState>();
  final page4key = GlobalKey<FormState>();
  final page5key = GlobalKey<FormState>();
  final page6key = GlobalKey<FormState>();


   
String? validatename(String? value) {
  final name = value?.trim() ?? '';
  if (name.isEmpty) return "must fill name";
  if (name.length < 2) return "must fill valid name";
  if (!RegExp(r'^[A-Za-z]').hasMatch(name)) {
    return "name must start with an alphabet";
  }
  return null;
}


String? validateage(String? value) {
  final age = value?.trim() ?? '';

  if (age.isEmpty) return "must fill age";

  if (!RegExp(r'^[0-9]+$').hasMatch(age)) {
    return "age must contain only numbers";
  }

  final ageValue = int.parse(age);

  if (ageValue < 18) {
    return "age must be at least 18";
  }

  if (ageValue > 100) {
    return "enter a valid age";
  }

  return null;
}

  String? validateemail(String? value) {
  final email = value?.trim() ?? '';

  if (email.isEmpty) return "must fill email";

  if (!RegExp(r'^[\w.-]+@([\w-]+\.)+[A-Za-z]{2,}$')
      .hasMatch(email)) {
    return "enter a valid email";
  }

  return null;
}

String? validatephone(String? value) {
  final phone = value?.trim() ?? '';

  if (phone.isEmpty) return "must fill phone number";

  if (!RegExp(r'^[0-9]+$').hasMatch(phone)) {
    return "phone number must contain only numbers";
  }

  if (phone.length != 10) {
    return "phone number must be 10 digits";
  }

  if (!RegExp(r'^[6-9]').hasMatch(phone)) {
    return "enter a valid phone number";
  }

  return null;
}

String? validatepassword(String? value) {
  final password = value?.trim() ?? '';

  if (password.isEmpty) return "must fill password";

  if (password.length < 8) {
    return "password must be at least 8 characters";
  }

  if (!RegExp(r'[A-Z]').hasMatch(password)) {
    return "password must contain an uppercase letter";
  }

  if (!RegExp(r'[a-z]').hasMatch(password)) {
    return "password must contain a lowercase letter";
  }

  if (!RegExp(r'[0-9]').hasMatch(password)) {
    return "password must contain a number";
  }

  if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
    return "password must contain a special character";
  }

  return null;
}

 
 
}
