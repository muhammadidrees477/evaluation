import 'package:evaluation/app/constants/app_constants.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

import 'app/routes/app_pages.dart';

void main()  async{
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();
  runApp(Hyoka());
}

class Hyoka extends StatefulWidget {
  // Create the initialization Future outside of `build`:
  @override
  _HyokaState createState() => _HyokaState();
}

class _HyokaState extends State<Hyoka> {
  final Future<FirebaseApp> _initialization = Firebase.initializeApp();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initialization,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return MaterialApp(
            home: Scaffold(
              body:Center(
                child: Text(
                  'Please Check your internet connection and Try again!',
                ),
              ),
            ),
          );
        }

        // Once complete, show your application
        if (snapshot.connectionState == ConnectionState.done) {
          SystemChrome.setSystemUIOverlayStyle(
            SystemUiOverlayStyle.dark.copyWith(
              statusBarColor: kBlackColor.withOpacity(0.4),
              statusBarBrightness: Brightness.light,
            ),
          );
          return GetMaterialApp(
            title: "Hyoka",
            debugShowCheckedModeBanner: false,
            initialRoute: AppPages.INITIAL,
            theme: ThemeData.light().copyWith(brightness: Brightness.dark),
            getPages: AppPages.routes,
          );
        }

        // Otherwise, show something whilst waiting for initialization to complete
        return MaterialApp(
          home: Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                valueColor: new AlwaysStoppedAnimation<Color>(
                  kOrangeColor,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
