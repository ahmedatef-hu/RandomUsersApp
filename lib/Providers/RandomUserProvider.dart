import 'package:material_ui/material_ui.dart';
import 'package:randomuser/Models/RandomUserModel.dart';
import 'package:randomuser/Services/RandomuserService.dart';

class Randomuserprovider extends ChangeNotifier {
  List<Randomusermodel>? randomusers;

  getUsersProvider() async {
    randomusers = await RandomuserService.GetUsersService();
    notifyListeners();
  }
}
