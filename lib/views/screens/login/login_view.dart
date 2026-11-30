import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mystacked/views/screens/login/login_viewmodel.dart';
import 'package:stacked/stacked.dart';
 

class Myloginview extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () {
        return LoginViewmodel();
      },
      builder: (BuildContext context, LoginViewmodel viewModel, Widget? child) {
        return Scaffold(
          body:  Form(key: viewModel.formkey, child: Column(children: [
            TextFormField(
              controller: viewModel.emailcontroller,
              decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10,))),
            ),
            SizedBox(height: 25,),
            
          ],)),
        );
      },
    );
  }
}