import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:mystacked/views/screens/registration/register_viewmodel.dart';
import 'package:mystacked/views/screens/registration/registraction_3.dart';
import 'package:stacked/stacked.dart';

class Registraction2 extends StatelessWidget {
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
                      key: viewModel.page2key,
                      child: Column(
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .center,
                        children: [
                          Text("Enter your AGE"),
                          SizedBox(height: 8),
                          TextFormField(
                             validator: viewModel.validateage,
                            controller: viewModel.agecontroller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: .circular(15),
                              ),
                              hintText: "18",
                               
                            ),
                          ),
                          SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () {
                                   if (viewModel.page2key.currentState!.validate()) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Registraction3(),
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
