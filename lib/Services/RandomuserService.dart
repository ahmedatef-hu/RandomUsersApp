import 'package:dio/dio.dart';
import 'package:randomuser/Models/RandomUserModel.dart';

class RandomuserService {
  static Future<List<Randomusermodel>> GetUsersService() async {
    Dio dio = Dio();

    Response response = await dio.get("https://randomuser.me/api/?results=10");

    List<dynamic> data = response.data["results"];

    return data.map((item) {
      return Randomusermodel.fromJson(item);
    }).toList();
  }
}
