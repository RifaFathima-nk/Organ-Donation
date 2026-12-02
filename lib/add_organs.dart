// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:organ_donation/login.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'home.dart';
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
//         useMaterial3: true,
//       ),
//       home: const MyOrganPage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }
//
// class MyOrganPage extends StatefulWidget {
//   const MyOrganPage({super.key, required this.title});
//
//
//
//   final String title;
//
//   @override
//   State<MyOrganPage> createState() => _MyOrganPageState();
// }
//
// class _MyOrganPageState extends State<MyOrganPage> {
//   TextEditingController OrganController= new TextEditingController();
//   TextEditingController DonorController= new TextEditingController();
//   TextEditingController RecipientController= new TextEditingController();
//   // TextEditingController DateController= new TextEditingController();
//   // TextEditingController StatusController= new TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//
//
//
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//
//         title: Text(widget.title),
//       ),
//       body: Center(
//
//
//         child: Column(
//
//
//
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextFormField(
//                   controller: OrganController,
//                   decoration: InputDecoration(border: OutlineInputBorder(),label: Text('Organ'))),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextFormField(
//                   controller: DonorController,
//                   decoration: InputDecoration(border: OutlineInputBorder(),label: Text('Donor'))),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextFormField(
//                   controller: RecipientController,
//                   decoration: InputDecoration(border: OutlineInputBorder(),label: Text('Recipient'))),
//             ),
//             // Padding(
//             //   padding: const EdgeInsets.all(8.0),
//             //   child: TextFormField(
//             //       controller: DateController,
//             //       decoration: InputDecoration(border: OutlineInputBorder(),label: Text('Date'))),
//             // ),
//             // Padding(
//             //   padding: const EdgeInsets.all(8.0),
//             //   child: TextFormField(
//             //       controller: StatusController,
//             //       decoration: InputDecoration(border: OutlineInputBorder(),label: Text('Status'))),
//             // ),
//
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: ElevatedButton(onPressed: () {
//                 _send_data();
//               }, child: Text('Addorgan') ),
//             )
//
//
//
//           ],
//         ),
//       ),
//       // floatingActionButton: FloatingActionButton(
//       //   onPressed: _incrementCounter,
//       //   tooltip: 'Increment',
//       //   child: const Icon(Icons.add),
//       // ),
//     );
//   }
//
//   void _send_data() async{
//
//     String organ=OrganController.text;
//     String donor=DonorController.text;
//     String recipient=RecipientController.text;
//     // String date=DateController.text;
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//
//     final urls = Uri.parse('$url/AddOrgan/');
//     try {
//
//       final response = await http.post(urls, body: {
//         "organ":organ,
//         "donor":donor,
//         "recipient":recipient,
//         // "date":date,
//
//
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//
//           Fluttertoast.showToast(msg: 'Organ Successfully Added');
//           Navigator.push(context, MaterialPageRoute(builder: (context) => HomeNewPage(title: "Login"),));
//         }else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       }
//       else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     }
//     catch (e){
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
// }


import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:organ_donation/login.dart';
import 'package:organ_donation/temp/pages/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const MyOrganPage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyOrganPage extends StatefulWidget {
  const MyOrganPage({super.key, required this.title});

  final String title;

  @override
  State<MyOrganPage> createState() => _MyOrganPageState();
}

class _MyOrganPageState extends State<MyOrganPage> {
  TextEditingController OrganController = new TextEditingController();
  TextEditingController DonorController = new TextEditingController();
  TextEditingController RecipientController = new TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: <Widget>[
            Card(
              color: Colors.blue, // Blue color for the card
              elevation: 5, // Adds shadow effect
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: OrganController,
                  decoration: InputDecoration(
                    border: InputBorder.none, // No border
                    label: Text(
                      'Organ',
                      style: TextStyle(color: Colors.white), // White label text
                    ),
                  ),
                ),
              ),
            ),
            Card(
              color: Colors.blue, // Blue color for the card
              elevation: 5,
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: DonorController,
                  decoration: InputDecoration(
                    border: InputBorder.none, // No border
                    label: Text(
                      'Donor',
                      style: TextStyle(color: Colors.white), // White label text
                    ),
                  ),
                ),
              ),
            ),
            Card(
              color: Colors.blue, // Blue color for the card
              elevation: 5,
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: RecipientController,
                  decoration: InputDecoration(
                    border: InputBorder.none, // No border
                    label: Text(
                      'Recipient',
                      style: TextStyle(color: Colors.white), // White label text
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  _send_data();
                },
                child: Text('Add Organ',style: TextStyle(color: Colors.black)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _send_data() async {
    String organ = OrganController.text;
    String donor = DonorController.text;
    String recipient = RecipientController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();

    final urls = Uri.parse('$url/AddOrgan/');
    try {
      final response = await http.post(urls, body: {
        "organ": organ,
        "donor": donor,
        "recipient": recipient,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Organ Successfully Added');
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}

