import 'package:dio/dio.dart';
import 'package:randomuser/Auth/AuthModel.dart';

class Authservice {
  static Future<Authmodel> SignUpService({
    required String name,
    required String phone,
    required String password,
    required String email,
  }) async {
    Dio dio = Dio();

    Response response = await dio.post(
      "https://elsewedyteam.runasp.net/api/Register/AddUser",
      data: {
        'name': name,
        'phone': phone,
        'password': password,
        'email': email,
      },
    );
    return Authmodel.fromJson(response.data);
  }

  static Future<Authmodel> LoginService({
    required String password,
    required String email,
  }) async {
    Dio dio = Dio();

    Response response = await dio.post(
      "https://elsewedyteam.runasp.net/api/Login/CheckUser",
      data: {'password': password, 'email': email},
    );
    return Authmodel.fromJson(response.data);
  }
}
