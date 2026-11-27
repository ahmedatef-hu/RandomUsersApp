import 'package:material_ui/material_ui.dart';

class CustomUserDetails extends StatelessWidget {
  final String title;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String imageUrl;
  CustomUserDetails({
    super.key,
    required this.title,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 60, horizontal: 30),
      height: 600,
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
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: Image.network(imageUrl),
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 15),
            padding: EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(6),
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(170, 223, 64, 251),
                  blurRadius: 6,
                  offset: Offset(0, 4),
                  spreadRadius: 6,
                ),
              ],
            ),
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: .bold,
              ),
            ),
          ),
          Text(name, style: TextStyle(fontSize: 24, fontWeight: .bold)),
          Container(
            margin: EdgeInsets.symmetric(vertical: 15),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.mail, color: Colors.purple, size: 30),
                  title: Container(
                    height: 50,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          "Contact",
                          style: TextStyle(fontWeight: .bold, fontSize: 20),
                        ),
                        Container(width: 80, child: Expanded(child: Divider())),
                      ],
                    ),
                  ),
                  subtitle: Container(
                    padding: EdgeInsets.only(top: 7),
                    height: 50,
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .start,
                      children: [
                        Expanded(child: Text("Email: ${email}")),
                        Expanded(child: Text("Phone: ${phone}")),
                      ],
                    ),
                  ),
                ),

                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  child: Expanded(
                    child: Divider(thickness: 1.2, color: Colors.black),
                  ),
                ),
                ListTile(
                  leading: Icon(
                    Icons.location_on,
                    color: Colors.purple,
                    size: 30,
                  ),
                  title: Container(
                    height: 50,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          "Address",
                          style: TextStyle(fontWeight: .bold, fontSize: 20),
                        ),
                        Container(width: 85, child: Expanded(child: Divider())),
                      ],
                    ),
                  ),
                  subtitle: Container(
                    padding: EdgeInsets.only(top: 7),
                    height: 50,
                    child: Expanded(child: Text("Location: ${address}")),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
