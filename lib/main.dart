import 'package:firebase_task/screens/booking/book_appointement.dart';
import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Ensures plugin services are initialized
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp()); // Call runApp *after* Firebase is initialized
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


// ...



  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // create a theme to use it globaly in your app to prevent to write the same code again and again
      theme: ThemeData(
          textTheme: TextTheme(
            titleLarge: TextStyle(color: Colors.blue, fontSize: 24, fontWeight: FontWeight.bold),
            titleMedium: TextStyle(color: Colors.deepOrange, fontSize: 18),
          )
      ),
      home: AppointementScreen(),
    );
  }
}

