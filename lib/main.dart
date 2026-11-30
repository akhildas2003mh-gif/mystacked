import 'package:material_ui/material_ui.dart';
import 'package:mystacked/views/screens/counter/counter_view.dart';
import 'package:mystacked/views/screens/login/login_view.dart';
import 'package:mystacked/views/screens/registration/registraction_1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      home: Registraction1()
    );
  }
}
 