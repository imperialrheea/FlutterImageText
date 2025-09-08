import 'package:flutter/material.dart';

/* The purpose of this syntax is to import the flutter Material Design library
#midget, tools for building the Material Design UI (google design system)

import - dart keyword to include external libraries

package:flutter - refers to the material package that comes with flutter

This is Essential for building flutter apps w/ a standard UI.
 **/

void main() { // Entry point of a flutter app
  runApp(const MyApp());  // runApp() that initialize the app and attached the root widget(MyApp) to the screen,
  //creates an instance of the MyApp widget, that marked const for compile-time (immutable)
}

class MyApp extends StatelessWidget {
  //MyApp is a custom class that extends statelessWidget
  //statelesswidget - base class for widgets that do not hold mutable state
  const MyApp({super.key}); //constructor


@override
  Widget build(BuildContext context) {
  return MaterialApp( // app structure
      title: 'Hello Flutter',
  theme: ThemeData(
    scaffoldBackgroundColor: Colors.blue,
    primarySwatch: Colors.blue,
  ),
  home: const MyHomePage(), //initial checkerboardOffscreenLayers:
  );

}
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JOJO19'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('assets/POSTER.jpg',
            width: 500,
            height: 500,),
            const SizedBox(height: 20),
            const Text(
              'STREET FIGHTER 2 THE MOVIE',
              style:TextStyle(fontSize: 59),
            ),
            const SizedBox(height: 50),
            const Text(
              'Street Fighter II: The Animated Movie follows Interpol agent Chun-Li and U.S. Major Guile as they try to dismantle the criminal organization Shadowlaw, led by the formidable M. Bison. Shadowlaw is using "monitor cyborgs" to track the worlds most powerful fighters, with the ultimate goal of kidnapping and brainwashing them into an army of supersoldiers.'
                  'Basically laban na to ay upang talunin si M. BISON!!',
                style:TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }

}
