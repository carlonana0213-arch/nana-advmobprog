import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeModel(),
      child: const MyApp(),
    ),
  );
}


/// This is App State 
class ThemeModel extends ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}

/// Root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Combined States',

      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),

      themeMode:
          themeModel.isDark ? ThemeMode.dark : ThemeMode.light,

      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Combined States"),

        actions: [
          Row(
            children: [
              
              Switch(
                value: themeModel.isDark,
                onChanged: (value) {
                  themeModel.toggleTheme();
                },
              ),
            
              const SizedBox(width: 10),
            ],
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "You have pressed the button this many times:",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 15),

            Text(
              "$_counter",
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: "Increment Counter",
        child: const Icon(Icons.add),
      ),
    );
  }
}