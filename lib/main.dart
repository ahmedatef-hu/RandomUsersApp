import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:randomuser/Auth/AuthProvider.dart';
import 'package:randomuser/Pages/HomePage.dart';
import 'package:randomuser/Pages/SignUpPage.dart';
import 'package:randomuser/Pages/UserDetialsPage.dart';
import 'package:randomuser/Providers/PasswordProvider.dart';
import 'package:randomuser/Providers/RandomUserProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Authprovider()),
        ChangeNotifierProvider(create: (context) => Randomuserprovider()),
        ChangeNotifierProvider(create: (context) => PasswordProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        debugShowCheckedModeBanner: false,
        home: Homepage(),
      ),
    );
  }
}
