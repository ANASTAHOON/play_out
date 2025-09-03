import 'package:flutter/material.dart';
import 'login.dart';
import 'calculator.dart';
import 'input_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: const Color(0xFF2c2c2e),
        scaffoldBackgroundColor: const Color(0xFF2c2c2e),
        textTheme: ThemeData.dark().textTheme.copyWith(
          bodyLarge: const TextStyle(color: Colors.black,),
          bodyMedium: const TextStyle(color: Colors.black,),
          headlineSmall: const TextStyle(color: Colors.white),),
      ),
      home: const LoginPage(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    CalculatorScreen(),
    InputScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Calculator',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'BMI',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor:Colors.teal,
        backgroundColor:Colors.white,
        unselectedItemColor:Color(0xFF2c2c2e),
        onTap: _onItemTapped,
          )
    );
  }
}
///o

