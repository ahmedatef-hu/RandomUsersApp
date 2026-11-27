import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:randomuser/Components/CustomUserDetails.dart';
import 'package:randomuser/Models/RandomUserModel.dart';

class Userdetialspage extends StatelessWidget {
  final Randomusermodel randomusermodel;
  Userdetialspage({super.key, required this.randomusermodel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: CustomUserDetails(
        title: randomusermodel.title,
        name: "${randomusermodel.first} ${randomusermodel.last}",
        email: randomusermodel.email,
        phone: randomusermodel.phone,
        address: randomusermodel.state,
        imageUrl: randomusermodel.medium,
      ),
    );
  }
}
