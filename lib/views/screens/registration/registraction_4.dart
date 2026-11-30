import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mystacked/views/screens/registration/register_viewmodel.dart';
import 'package:stacked/stacked.dart';

class Registraction4 extends StatelessWidget {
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
                      key: viewModel.page4key,
                      child: Column(
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .center,
                        children: [
                          Text("Enter Password"),
                          SizedBox(height: 8),
                          TextFormField(
                            // obscureText: true,
                            validator: viewModel.validatepassword,
                            controller: viewModel.passwordcontroller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: .circular(15),
                              ),
                              hintText: "000000",
                              prefixIcon: Icon(Icons.lock_outline),
                            ),
                          ),
                          SizedBox(height: 16),
                          Text("Re-enter the Password"),
                          SizedBox(height: 8),
                          TextFormField(
                            validator: (v) {
                              if (v != viewModel.passwordcontroller.text) {
                                return "Miss match";
                              }
                              return null;
                            },
                            controller: viewModel.emailcontroller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: .circular(15),
                              ),
                              hintText: "000000",
                              prefixIcon: Icon(Icons.lock_outline),
                            ),
                          ),
                          SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () {
                              if (viewModel.page4key.currentState!.validate()) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Password set successfully!"),
                                    backgroundColor: Colors.green,
                                    duration: Duration(seconds: 3),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            },
                            child: Text("NEXT"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              minimumSize: Size(
                                MediaQuery.widthOf(context),
                                50,
                              ),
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
