import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:practiseapp2/screens/categories.dart';
import 'package:practiseapp2/screens/navbarcrousel.dart';

@RoutePage()

class TransitionPage extends StatefulWidget {
  const TransitionPage({super.key});

  @override
  State<TransitionPage> createState() => _TransitionPageState();
}

class _TransitionPageState extends State<TransitionPage> {
  int _selectedIndex = 0; // defaults to the first item
  // the text style for the optiond that we have set
  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
      // function to handle the tap on the bottom navigation bar items
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  static const List<Widget> _widgetOptions =< Widget>[
    ViewCrouselPage(),
    CategoriesPage(),
    Text(
      'Search',
      style: optionStyle,
    ),
    Text(
      'Profile',
      style: optionStyle,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      backgroundColor: Colors.orangeAccent,
      // created an app bar with leading, title and actions
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: const Text('Bottom Navigation Bar Example'),
        centerTitle: true, // make the title to center
        // the actions are placed at the right side of the app bar can be used as per need
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0), // the gap of 8 pixels from all sides
            child: Icon(Icons.settings),
          ),
          SizedBox(width: 10,),
          Padding(
            padding: const EdgeInsets.all(8.0), // the gap of 8  pixels from all sides
            child: Icon(Icons.notification_add_rounded),
          )
        ],
        
      ),
      body: Center(child: _widgetOptions.elementAt(_selectedIndex),),// shows the content in the body center of the screen based on the selected index of
      // the bottom navigation bar for showing the options
          bottomNavigationBar: BottomNavigationBar(items: const <BottomNavigationBarItem> [
          BottomNavigationBarItem(icon:Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon:Icon(Icons.list_outlined), label: 'Categories'),
          BottomNavigationBarItem(icon:Icon(Icons.search), label: 'search'),
          BottomNavigationBarItem(icon:Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex, // for getting the current selected index
        selectedItemColor: Colors.indigoAccent, // selected item color
        unselectedItemColor: Colors.blueGrey, // unselected item color
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold), // selected label text style
        showUnselectedLabels: true, // make the unselected label to show
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,),
      ),
    );
  }
}