import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// MAIN APP AND THEME
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodie App',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// MAIN SCREEN WITH BOTTOM NAVIGATION
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    MenuScreen(),
    ProfileScreen(),
  ];

  final List<String> titles = [
    'Foodie App',
    'Food Menu',
    'Customer Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedIndex]),
        centerTitle: true,
      ),

      body: screens[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.deepOrange,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// HOME SCREEN
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.fastfood,
            size: 90,
            color: Colors.deepOrange,
          ),
          const SizedBox(height: 20),

          const Text(
            'Welcome to Foodie',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          const Text('Delicious food, delivered to you'),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Welcome to Foodie!'),
                ),
              );
            },
            child: const Text('Order Now'),
          ),
        ],
      ),
    );
  }
}

// MENU SCREEN
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final foods = ['Pizza', 'Burger', 'Pasta', 'Sandwich'];
    final costs = ['Rs.250/-', 'Rs.159/-', 'Rs.100/-', 'Rs.200/-'];

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: foods.length,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: const Icon(
              Icons.fastfood,
              color: Colors.deepOrange,
            ),
            title: Text(foods[index]),
            subtitle: Text(costs[index]),
            trailing: const Icon(Icons.arrow_forward_ios),
          ),
        );
      },
    );
  }
}

// PROFILE SCREEN
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        elevation: 5,
        margin: const EdgeInsets.all(20),
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 40,
                child: Icon(Icons.person, size: 45),
              ),

              const SizedBox(height: 15),

              const Text('Name : SONA RAJENDREN'),

              const SizedBox(height: 10),

              const Text('Email : sona@gmail.com'),
            ],
          ),
        ),
      ),
    );
  }
}

// SCREEN 3: DEPARTMENTS USING GRIDVIEW
class DepartmentsScreen extends StatelessWidget {
  const DepartmentsScreen({super.key});

  final departments = const [
    "Computer Science",
    "Mathematics",
    "Physics",
    "Commerce",
    "Management",
    "Electronics",
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),

      itemCount: departments.length,

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 2.0,
      ),

      itemBuilder: (context, i) {
        return Card(
          elevation: 4,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.school,
                size: 40,
                color: Colors.indigo,
              ),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.all(4),
                child: Text(
                  departments[i],
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}