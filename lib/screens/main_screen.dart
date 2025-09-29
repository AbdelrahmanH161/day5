import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:day5/screens/home_screen.dart';
import 'package:day5/screens/profile_screen.dart';
import 'package:day5/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 1;

  // PersistentTabController _controller = PersistentTabController(
  //   initialIndex: 0,
  // );

  List<Widget> _screens = [
    ProfileScreen(),
    HomeScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text("hi flutter")),
      body: _screens[index],
      bottomNavigationBar: CircleNavBar(
        activeIcons: const [
          Icon(Icons.person, color: Colors.deepPurple),
          Icon(Icons.home, color: Colors.deepPurple),
          Icon(Icons.favorite, color: Colors.deepPurple),
        ],
        inactiveIcons: const [Text("My"), Text("Home"), Text("Like")],
        color: Colors.white,
        circleColor: Colors.white,
        height: 60,
        circleWidth: 60,
        activeIndex: index,
        onTap: (v) {
          // TODO
          setState(() {
            index = v;
          });
        },
        // tabCurve: ,
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
        cornerRadius: const BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
          bottomRight: Radius.circular(24),
          bottomLeft: Radius.circular(24),
        ),
        shadowColor: Colors.deepPurple,
        circleShadowColor: Colors.deepPurple,
        elevation: 10,
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Colors.blue, Colors.red],
        ),
        circleGradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Colors.blue, Colors.red],
        ),
      ),
    );
  }
}


// BottomNavigationBar(
//         selectedItemColor: Colors.red,
//         unselectedItemColor: Colors.blue,
//         onTap: (value) {
//           setState(() {
//             index = value;
//           });
//         },
//         currentIndex: index,
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_2_outlined),
//             label: "profile",
//             activeIcon: Icon(Icons.person_2),
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined),
//             label: "home",
//             activeIcon: Icon(Icons.home),
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings_outlined),
//             label: "settings",
//             activeIcon: Icon(Icons.settings),
//           ),
//         ],
//       )



// PersistentTabView(
//         context,
//         controller: _controller,
//         screens: _screens,
//         items: [
//           PersistentBottomNavBarItem(icon: Icon(Icons.home), title: ("Home")),
//           PersistentBottomNavBarItem(
//             icon: Icon(Icons.settings),
//             title: ("Settings"),
//           ),
//           PersistentBottomNavBarItem(
//             icon: Icon(Icons.settings),
//             title: ("Settings"),
//           ),
//         ],
//         handleAndroidBackButtonPress: true, // Default is true.
//         resizeToAvoidBottomInset:
//             true, // This needs to be true if you want to move up the screen on a non-scrollable screen when keyboard appears. Default is true.
//         stateManagement: true, // Default is true.
//         hideNavigationBarWhenKeyboardAppears: true,
//         // popBehaviorOnSelectedNavBarItemPress: PopActionScreensType.all,
//         padding: const EdgeInsets.only(top: 8),
//         backgroundColor: Colors.grey.shade900,
//         isVisible: true,
//         animationSettings: const NavBarAnimationSettings(
//           navBarItemAnimation: ItemAnimationSettings(
//             // Navigation Bar's items animation properties.
//             duration: Duration(milliseconds: 400),
//             curve: Curves.ease,
//           ),
//           screenTransitionAnimation: ScreenTransitionAnimationSettings(
//             // Screen transition animation on change of selected tab.
//             animateTabTransition: true,
//             duration: Duration(milliseconds: 200),
//             screenTransitionAnimationType: ScreenTransitionAnimationType.fadeIn,
//           ),
//         ),
//         confineToSafeArea: true,
//         navBarHeight: kBottomNavigationBarHeight,
//         navBarStyle:
//             NavBarStyle.style16, // Choose the nav bar style with this property
//       )