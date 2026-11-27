import 'package:material_ui/material_ui.dart';
import 'package:randomuser/Auth/AuthModel.dart';
import 'package:randomuser/Auth/AuthService.dart';

class Authprovider extends ChangeNotifier {
  Authmodel? authmodel;

  SignUpProvider({
    required String name,
    required String phone,
    required String password,
    required String email,
  }) async {
    authmodel = await Authservice.SignUpService(
      name: name,
      phone: phone,
      password: password,
      email: email,
    );
  }

  LoginProvider({required String password, required String email}) async {
    authmodel = await Authservice.LoginService(
      password: password,
      email: email,
    );
  }
}
