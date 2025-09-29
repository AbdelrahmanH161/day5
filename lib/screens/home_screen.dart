import 'package:day5/model/prouduct_model.dart';
import 'package:day5/screens/proudect_details.dart';
import 'package:day5/screens/splash_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ProuductModel> _list = [
    ProuductModel(
      name: "proudct 1",
      dis: "proudct 1",
      imageurl:
          "https://www.wordstream.com/wp-content/uploads/2021/07/amazon-seo-product-images.jpg",
      price: 20.0,
    ),
    ProuductModel(
      name: "proudct 2",
      dis: "proudct 2",
      imageurl:
          "https://www.wordstream.com/wp-content/uploads/2021/07/amazon-seo-product-images.jpg",
      price: 30.0,
    ),
    ProuductModel(
      name: "proudct 3",
      dis: "proudct 3",
      imageurl:
          "https://www.wordstream.com/wp-content/uploads/2021/07/amazon-seo-product-images.jpg",
      price: 40.0,
    ),
    ProuductModel(
      name: "proudct 4",
      dis: "proudct 4",
      imageurl:
          "https://www.wordstream.com/wp-content/uploads/2021/07/amazon-seo-product-images.jpg",
      price: 50.0,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Text("Proudct"),
          Expanded(
            child: ListView(
              children: [
                ..._list.map(
                  (item) => InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, "/pro", arguments: item);

                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) => ProudectDetails(item: item),
                      //   ),
                      // );
                    },
                    child: Card(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(item.imageurl),
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          Column(
                            children: [
                              Text(item.name),
                              SizedBox(height: 5),
                              Text(item.dis),
                            ],
                          ),
                          Spacer(),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [Text("${item.price}")],
                          ),
                        ],
                      ),
                    ),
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

// class HomeScreen extends StatelessWidget {
//   // int count;
//   HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       initialIndex: 1,
//       length: 9,
//       child: Scaffold(
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           title: Text("home"),
//           elevation: 5,
//           backgroundColor: Colors.blue,
//           bottom: TabBar(
//             isScrollable: true,
//             tabs: [
//               Tab(icon: Icon(Icons.info), text: "Info"),
//               Tab(icon: Icon(Icons.post_add), text: "Posts"),
//               Tab(icon: Icon(Icons.settings), text: "Settings"),
//               Tab(icon: Icon(Icons.info), text: "Info"),
//               Tab(icon: Icon(Icons.post_add), text: "Posts"),
//               Tab(icon: Icon(Icons.settings), text: "Settings"),
//               Tab(icon: Icon(Icons.info), text: "Info"),
//               Tab(icon: Icon(Icons.post_add), text: "Posts"),
//               Tab(icon: Icon(Icons.settings), text: "Settings"),
//             ],
//           ),
//         ),
//         body: TabBarView(
//           physics: NeverScrollableScrollPhysics(),
//           children: [
//             Center(child: Text("")),
//             Center(
//               child: ElevatedButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 child: Text("go back"),
//               ),
//             ),
//             Center(child: Text("settings")),
//             Center(child: Text("info")),
//             Center(child: Text("post_add")),
//             Center(child: Text("settings")),
//             Center(child: Text("info")),
//             Center(child: Text("post_add")),
//             Center(child: Text("settings")),
//           ],
//         ),
//       ),
//     );
//   }
// }
