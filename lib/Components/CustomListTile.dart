import 'package:material_ui/material_ui.dart';

class CustomListTile extends StatelessWidget {
  final String imageurl;
  final String name;
  final String email;
  CustomListTile({
    super.key,
    required this.imageurl,
    required this.name,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: const Color.fromARGB(255, 255, 255, 255),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(46, 158, 158, 158),
            blurRadius: 6,
            offset: Offset(0, 4),
            spreadRadius: 6,
          ),
        ],
      ),
      margin: EdgeInsets.all(15),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(10),
          child: Image.network(imageurl, fit: BoxFit.cover),
        ),
        title: Text(name, style: TextStyle(fontSize: 14, fontWeight: .bold)),
        subtitle: Text(email),
      ),
    );
  }
}
