// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:http/http.dart' as http;
// import 'package:organ_donation/add_organs.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home.dart';
//
// void main() {
//   runApp(const ViewOrgan());
// }
//
// class ViewOrgan extends StatelessWidget {
//   const ViewOrgan({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Organ',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewOrganPage(title: 'View Organ'),
//     );
//   }
// }
//
// class ViewOrganPage extends StatefulWidget {
//   const ViewOrganPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewOrganPage> createState() => _ViewOrganPageState();
// }
//
// class _ViewOrganPageState extends State<ViewOrganPage> {
//
//   _ViewOrganPageState(){
//     ViewOrgan();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> organ_= <String>[];
//   List<String> donor_= <String>[];
//   List<String> recipient_= <String>[];
//   List<String> date_= <String>[];
//   List<String> status_= <String>[];
//
//   Future<void> ViewOrgan() async {
//     List<String> id = <String>[];
//     List<String> organ = <String>[];
//     List<String> donor = <String>[];
//     List<String> recipient = <String>[];
//     List<String> date = <String>[];
//     List<String> status = <String>[];
//
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/ViewOrgan/';
//
//       var data = await http.post(Uri.parse(url), body: {
//
//         'lid':lid
//
//       });
//       var jsondata = json.decode(data.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr.length);
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         organ.add(arr[i]['organ'].toString());
//         donor.add(arr[i]['donor'].toString());
//         recipient.add(arr[i]['recipient'].toString());
//         date.add(arr[i]['date'].toString());
//         status.add(arr[i]['status'].toString());
//       }
//
//       setState(() {
//         id_ = id;
//         organ_ = organ;
//         donor_ = donor;
//         recipient_ = recipient;
//         date_ = date;
//         status_ = status;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//       //there is error during converting file image to base64 encoding.
//     }
//   }
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//
//
//
//     return WillPopScope(
//       onWillPop: () async{ return true; },
//       child: Scaffold(
//         appBar: AppBar(
//           leading: BackButton( onPressed:() {
//
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => HomeNewPage(title: '')),);
//
//           },),
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           title: Text(widget.title),
//         ),
//         body: ListView.builder(
//           physics: BouncingScrollPhysics(),
//           // padding: EdgeInsets.all(5.0),
//           // shrinkWrap: true,
//           itemCount: id_.length,
//           itemBuilder: (BuildContext context, int index) {
//             return ListTile(
//               onLongPress: () {
//                 print("long press" + index.toString());
//               },
//               title: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     children: [
//                       Card(
//                         child:
//                         Row(
//                             children: [
//                               Column(
//                                 children: [
//
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(organ_[index]),
//                                   ),
//
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(donor_[index]),
//                                   ),
//
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(recipient_[index]),
//                                   ),
//
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(date_[index]),
//                                   ),
//
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(status_[index]),
//                                   ),
//                                 ],
//                               ),
//
//                             ]
//                         ),
//
//                         elevation: 8,
//                         margin: EdgeInsets.all(10),
//                       ),
//                     ],
//                   )),
//             );
//           },
//         ),
//         floatingActionButton: FloatingActionButton(onPressed: () {
//
//           Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => MyOrganPage(title: '',)));
//
//         },
//           child: Icon(Icons.plus_one),
//         ),
//
//
//       ),
//     );
//   }
// }









import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:http/http.dart' as http;
import 'package:organ_donation/add_organs.dart';
import 'package:organ_donation/temp/pages/home_page.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'home.dart';

void main() {
  runApp(const ViewOrgan());
}

class ViewOrgan extends StatelessWidget {
  const ViewOrgan({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Organ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue, // Set the AppBar background color to blue
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.blue, // Set FAB background color to blue
        ),
        cardTheme: CardTheme(
          color: Colors.blue.shade50, // Light blue color for card background
          elevation: 8,
          margin: EdgeInsets.all(10),
        ),
        textTheme: TextTheme(
          bodyText1: TextStyle(color: Colors.blue.shade900), // Blue color for body text
          bodyText2: TextStyle(color: Colors.blue.shade900),
        ),
      ),
      home: const ViewOrganPage(title: 'View Organ'),
    );
  }
}

class ViewOrganPage extends StatefulWidget {
  const ViewOrganPage({super.key, required this.title});

  final String title;

  @override
  State<ViewOrganPage> createState() => _ViewOrganPageState();
}

class _ViewOrganPageState extends State<ViewOrganPage> {

  _ViewOrganPageState(){
    ViewOrgan();
  }

  List<String> id_ = <String>[];
  List<String> organ_= <String>[];
  List<String> donor_= <String>[];
  List<String> recipient_= <String>[];
  List<String> date_= <String>[];
  List<String> status_= <String>[];

  Future<void> ViewOrgan() async {
    List<String> id = <String>[];
    List<String> organ = <String>[];
    List<String> donor = <String>[];
    List<String> recipient = <String>[];
    List<String> date = <String>[];
    List<String> status = <String>[];


    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/ViewOrgan/';

      var data = await http.post(Uri.parse(url), body: {
        'lid':lid
      });
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        organ.add(arr[i]['organ'].toString());
        donor.add(arr[i]['donor'].toString());
        recipient.add(arr[i]['recipient'].toString());
        date.add(arr[i]['date'].toString());
        status.add(arr[i]['status'].toString());
      }

      setState(() {
        id_ = id;
        organ_ = organ;
        donor_ = donor;
        recipient_ = recipient;
        date_ = date;
        status_ = status;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      // Error handling
    }
  }

  @override
  Widget build(BuildContext context) {

    return WillPopScope(
      onWillPop: () async{ return true; },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton( onPressed:() {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),);
          },),
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(widget.title),
        ),
        body: ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: id_.length,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              onLongPress: () {
                print("long press" + index.toString());
              },
              title: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Card(
                        child: Row(
                            children: [
                              Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(5),
                                    child: Text(organ_[index], style: TextStyle(color: Colors.blue.shade900)),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(5),
                                    child: Text(donor_[index], style: TextStyle(color: Colors.blue.shade900)),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(5),
                                    child: Text(recipient_[index], style: TextStyle(color: Colors.blue.shade900)),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(5),
                                    child: Text(date_[index], style: TextStyle(color: Colors.blue.shade900)),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(5),
                                    child: Text(status_[index], style: TextStyle(color: Colors.blue.shade900)),
                                  ),
                                ],
                              ),
                            ]
                        ),
                        elevation: 8,
                        margin: EdgeInsets.all(10),
                      ),
                    ],
                  )
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MyOrganPage(title: '',))
          );
        },
          child: Icon(Icons.plus_one),
        ),
      ),
    );
  }
}
