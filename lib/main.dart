import 'package:flutter/material.dart';
import 'package:proj_using_mvvm/viewmodel/auth_view_model.dart';
import 'package:proj_using_mvvm/utils/routes/routes.dart';
import 'package:proj_using_mvvm/utils/routes/routes_name.dart';
import 'package:proj_using_mvvm/viewmodel/user_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => AuthViewModel()),
      ChangeNotifierProvider(create: (_) => UserViewModel()),
    ],
    child: const MaterialApp(
      initialRoute: RoutesName.splash,
      onGenerateRoute: Routes.generateRoute,
    ),
    );
  }
}
