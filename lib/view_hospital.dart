// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:http/http.dart' as http;
// import 'package:organ_donation/temp/pages/home_page.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewHospital());
// }
//
// class ViewHospital extends StatelessWidget {
//   const ViewHospital({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Hospital',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewHospitalPage(title: 'View Hospital'),
//     );
//   }
// }
//
// class ViewHospitalPage extends StatefulWidget {
//   const ViewHospitalPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewHospitalPage> createState() => _ViewHospitalPageState();
// }
//
// class _ViewHospitalPageState extends State<ViewHospitalPage> {
//
//   _ViewHospitalPageState(){
//     ViewHospital();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> name_ = <String>[];
//   List<String> phoneno_= <String>[];
//   List<String> place_= <String>[];
//   List<String> post_= <String>[];
//   List<String> pin_= <String>[];
//   List<String> email_= <String>[];
//   List<String> photo_= <String>[];
//   List<String> district_= <String>[];
//   List<String> state_= <String>[];
//
//   Future<void> ViewHospital() async {
//     List<String> id = <String>[];
//     List<String> name = <String>[];
//     List<String> phoneno = <String>[];
//     List<String> email= <String>[];
//     // List<String> status = <String>[];
//     List<String> place= <String>[];
//     List<String> post = <String>[];
//     List<String> pin = <String>[];
//     List<String> photo = <String>[];
//     List<String> state = <String>[];
//     List<String> district = <String>[];
//
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/Viewhospital/';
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
//         name.add(arr[i]['name'].toString());
//         phoneno.add(arr[i]['phone_No'].toString());
//         place.add(arr[i]['place'].toString());
//         post.add(arr[i]['post'].toString());
//         pin.add(arr[i]['pin'].toString());
//         email.add(arr[i]['email'].toString());
//         photo.add(arr[i]['photo'].toString());
//         district.add(arr[i]['district'].toString());
//         state.add(arr[i]['state'].toString());
//       }
//
//       setState(() {
//         id_ = id;
//         name_ = name;
//         phoneno_ = phoneno;
//         place_ = place;
//         post_ = post;
//         pin_ = pin;
//         email_ = email;
//         photo_ = photo;
//         district_ = district;
//         state_ = state;
//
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
//               MaterialPageRoute(builder: (context) => HomePage()),);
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
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(name_[index]),
//                                   ),
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(phoneno_[index]),
//                                   ),    Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(place_[index]),
//                                   ),  Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(post_[index]),
//                                   ),
//
//
//                                    Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(pin_[index]),
//                                   ),
//
//
//                                    Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(email_[index]),
//                                   ),
//
//
//                                   Padding(
//                                   padding: EdgeInsets.all(5),
//                                   child: Text(photo_[index]),
//                                   ),
//
//                                   Padding(
//                                   padding: EdgeInsets.all(5),
//                                   child: Text(district_[index]),
//                                   ),
//
//                                   Padding(
//                                   padding: EdgeInsets.all(5),
//                                   child: Text(state_[index]),
//                                    ),
//                                   ],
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
//
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:organ_donation/temp/pages/home_page.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ViewHospital());
}

class ViewHospital extends StatelessWidget {
  const ViewHospital({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Hospital',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const ViewHospitalPage(title: 'View Hospital'),
    );
  }
}

class ViewHospitalPage extends StatefulWidget {
  const ViewHospitalPage({super.key, required this.title});

  final String title;

  @override
  State<ViewHospitalPage> createState() => _ViewHospitalPageState();
}

class _ViewHospitalPageState extends State<ViewHospitalPage> {
  _ViewHospitalPageState() {
    ViewHospital();
  }

  List<String> id_ = <String>[];
  List<String> name_ = <String>[];
  List<String> phoneno_ = <String>[];
  List<String> place_ = <String>[];
  List<String> post_ = <String>[];
  List<String> pin_ = <String>[];
  List<String> email_ = <String>[];
  List<String> photo_ = <String>[];
  List<String> district_ = <String>[];
  List<String> state_ = <String>[];

  Future<void> ViewHospital() async {
    List<String> id = <String>[];
    List<String> name = <String>[];
    List<String> phoneno = <String>[];
    List<String> email = <String>[];
    List<String> place = <String>[];
    List<String> post = <String>[];
    List<String> pin = <String>[];
    List<String> photo = <String>[];
    List<String> state = <String>[];
    List<String> district = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/Viewhospital/';

      var data = await http.post(Uri.parse(url), body: {
        'lid': lid
      });
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        name.add(arr[i]['name'].toString());
        phoneno.add(arr[i]['phone_No'].toString());
        place.add(arr[i]['place'].toString());
        post.add(arr[i]['post'].toString());
        pin.add(arr[i]['pin'].toString());
        email.add(arr[i]['email'].toString());
        photo.add(arr[i]['photo'].toString());
        district.add(arr[i]['district'].toString());
        state.add(arr[i]['state'].toString());
      }

      setState(() {
        id_ = id;
        name_ = name;
        phoneno_ = phoneno;
        place_ = place;
        post_ = post;
        pin_ = pin;
        email_ = email;
        photo_ = photo;
        district_ = district;
        state_ = state;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },),
          backgroundColor: Theme
              .of(context)
              .colorScheme
              .primary,
          title: Text(widget.title),
        ),
        body: ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: id_.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                color: Colors.blue[400], // Blue background color for the card
                elevation: 8, // Card elevation for a shadow effect
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Rounded corners
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Hospital Name (Title)
                      Text(
                        name_[index],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // White color for title text
                        ),
                      ),
                      SizedBox(height: 8),
                      // Phone Number
                      Text(
                        "Phone: ${phoneno_[index]}",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      // Place
                      Text(
                        "Place: ${place_[index]}",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      // Post
                      Text(
                        "Post: ${post_[index]}",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      // Pin
                      Text(
                        "Pin: ${pin_[index]}",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      // Email
                      Text(
                        "Email: ${email_[index]}",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      // Photo (Optional)
                      Text(
                        "Photo: ${photo_[index]}",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      // District
                      Text(
                        "District: ${district_[index]}",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      // State
                      Text(
                        "State: ${state_[index]}",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
