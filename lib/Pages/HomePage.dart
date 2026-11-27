import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:randomuser/Components/CustomListTile.dart';
import 'package:randomuser/Pages/UserDetialsPage.dart';
import 'package:randomuser/Providers/RandomUserProvider.dart';

class Homepage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    Randomuserprovider randomuserprovider = Provider.of<Randomuserprovider>(
      context,
    );
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.purple,
        onPressed: () {
          randomuserprovider.getUsersProvider();
        },
        label: Icon(Icons.replay_outlined, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Container(
        color: Colors.purple,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 15),
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
              child: Row(
                crossAxisAlignment: .center,
                mainAxisAlignment: .spaceBetween,
                children: [
                  Icon(Icons.menu, color: Colors.white),
                  Text(
                    "Random User App",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: .bold,
                    ),
                  ),
                  Icon(Icons.notifications_outlined, color: Colors.white),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                  color: Colors.white,
                ),
                padding: EdgeInsets.symmetric(vertical: 40, horizontal: 15),
                child: Consumer<Randomuserprovider>(
                  builder: (context, value, child) {
                    if (value.randomusers == null) {
                      value.getUsersProvider();
                      return Center(child: CircularProgressIndicator());
                    } else {
                      return ListView.builder(
                        itemCount: value.randomusers!.length,
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Userdetialspage(
                                randomusermodel: value.randomusers![index],
                              ),
                            ),
                          ),
                          child: CustomListTile(
                            imageurl: value.randomusers![index].medium,
                            name:
                                "${value.randomusers![index].title} ${value.randomusers![index].first} ${value.randomusers![index].last}",
                            email: value.randomusers![index].email,
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
