import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:mystacked/views/screens/registration/register_viewmodel.dart';
import 'package:mystacked/views/screens/registration/registraction_4.dart';
import 'package:stacked/stacked.dart';

class Registraction3 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<RegisterViewmodel>.nonReactive(
      viewModelBuilder: () {
        return RegisterViewmodel();
      },
      builder:
          (BuildContext context, RegisterViewmodel viewModel, Widget? child) {
            return Scaffold(
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: MediaQuery.heightOf(context),
                    child: Form(
                      key: viewModel.page3key,
                      child: Column(
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .center,
                        children: [
                          Text("Enter your Phone Number"),
                          SizedBox(height: 8),
                          TextFormField(
                            validator: viewModel.validatephone,
                            controller: viewModel.phonecontroller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: .circular(15),
                              ),
                              hintText: "0000000000",
                              prefixIcon: Icon(Icons.phone_android_outlined),
                            ),
                          ),
                          SizedBox(height: 16),
                          Text("Enter your Email"),
                          SizedBox(height: 8),
                          TextFormField(
                            validator: viewModel.validateemail,
                            controller: viewModel.emailcontroller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: .circular(15),
                              ),
                              hintText: "email@gmail.com",
                              prefixIcon: Icon(Icons.email_outlined),
                            ),
                          ),
                          SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () {
                                   if (viewModel.page3key.currentState!.validate()) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Registraction4(),
                                  ),
                                );
                              }
                            },
                            child: Text("NEXT"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              minimumSize: Size(MediaQuery.widthOf(context), 50)
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
    );
  }
}
