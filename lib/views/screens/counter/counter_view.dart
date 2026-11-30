import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mystacked/views/screens/counter/counter_viewmodel.dart';
import 'package:stacked/stacked.dart';

class CounterView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<CounterViewModel>.nonReactive(
      viewModelBuilder: () {
        return CounterViewModel();
      },
      builder:
          (BuildContext context, CounterViewModel viewModel, Widget? child) {
            print("build");
            return Scaffold(
              body: Center(
                child: ListenableBuilder(
                  listenable: viewModel,
                  builder: (BuildContext context, Widget? child) {
                    return Text("${viewModel.count}");
                  },
                ),
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  viewModel.Increment();
                },
              ),
            );
          },
    );
  }
}
