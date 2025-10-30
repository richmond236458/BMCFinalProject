import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:todo_firebase_app/firebase_option.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:todo_firebase_app/screens/login_screen.dart';


void main () async{
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform

  );
  runApp(const MyApp());
  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ecommerce Store',
      theme: ThemeData(
        primarySwatch: Colors.amber,
      ),
      // 3. A simple placeholder for our home screen
      home: const LoginScreen(),
    );

  }
}







