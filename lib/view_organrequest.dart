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
//   runApp(const ViewOrganrequest());
// }
//
// class ViewOrganrequest extends StatelessWidget {
//   const ViewOrganrequest({super.key});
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
//       home: const ViewOrganrequestPage(title: 'View Organ'),
//     );
//   }
// }
//
// class ViewOrganrequestPage extends StatefulWidget {
//   const ViewOrganrequestPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewOrganrequestPage> createState() => _ViewOrganrequestPage();
// }
//
// class _ViewOrganrequestPage extends State<ViewOrganrequestPage> {
//
//   _ViewOrganrequestPage(){
//     ViewOrganrequest();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> date_= <String>[];
//   List<String> time_= <String>[];
//   List<String> status_= <String>[];
//   List<String> ORGAN_= <String>[];
//
//   Future<void> ViewOrganrequest() async {
//     List<String> id = <String>[];
//     List<String> date = <String>[];
//     List<String> time = <String>[];
//     List<String> status = <String>[];
//     List<String> ORGAN = <String>[];
//
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/ViewOrganrequest/';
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
//         date.add(arr[i]['date'].toString());
//         time.add(arr[i]['time'].toString());
//         status.add(arr[i]['status'].toString());
//         ORGAN.add(arr[i]['ORGAN'].toString());
//       }
//
//       setState(() {
//         id_ = id;
//         date_ = date;
//         time_ = time;
//         status_ = status;
//         ORGAN_ = ORGAN;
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
//                                     child: Text(date_[index]),
//                                   ),
//
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(time_[index]),
//                                   ),
//
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(status_[index]),
//                                   ),
//
//
//
//                                   Padding(
//                                     padding: EdgeInsets.all(5),
//                                     child: Text(ORGAN_[index]),
//                                   ),
//                                   ElevatedButton(onPressed: () async {
//
//
//                                     SharedPreferences sh = await SharedPreferences.getInstance();
//                                     String url = sh.getString('url').toString();
//                                     String lid = sh.getString('lid').toString();
//
//                                     final urls = Uri.parse('$url/Sendrequest/');
//                                     try {
//                                       final response = await http.post(urls, body: {
//
//                                         'lid':lid,
//                                         'oid':id_[index]
//
//                                       });
//                                       if (response.statusCode == 200) {
//                                         String status = jsonDecode(response.body)['status'];
//                                         if (status=='ok') {
//                                           Fluttertoast.showToast(msg: 'Send Successfully');
//                                           Navigator.push(
//                                               context,
//                                               MaterialPageRoute(builder: (context) => HomeNewPage(title: '',)));
//                                         }else {
//                                           Fluttertoast.showToast(msg: 'Send failed');
//                                         }
//                                       }
//                                       else {
//                                         Fluttertoast.showToast(msg: 'Network Error');
//                                       }
//                                     }
//                                     catch (e){
//                                       Fluttertoast.showToast(msg: e.toString());
//                                     }
//
//
//
//
//                                   }, child: Text("sendrequest"))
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
//         // floatingActionButton: FloatingActionButton(onPressed: () {
//         //
//         //   Navigator.push(
//         //       context,
//         //       MaterialPageRoute(builder: (context) => MyOrganPage(title: '',)));
//         //
//         // },
//         //   child: Icon(Icons.plus_one),
//         // ),
//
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
import 'home.dart';

void main() {
  runApp(const ViewOrganrequest());
}

class ViewOrganrequest extends StatelessWidget {
  const ViewOrganrequest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Organ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const ViewOrganrequestPage(title: 'View Organ'),
    );
  }
}

class ViewOrganrequestPage extends StatefulWidget {
  const ViewOrganrequestPage({super.key, required this.title});

  final String title;

  @override
  State<ViewOrganrequestPage> createState() => _ViewOrganrequestPage();
}

class _ViewOrganrequestPage extends State<ViewOrganrequestPage> {
  List<String> id_ = <String>[];
  List<String> date_ = <String>[];
  List<String> time_ = <String>[];
  List<String> status_ = <String>[];
  List<String> ORGAN_ = <String>[];

  Future<void> ViewOrganrequest() async {
    List<String> id = <String>[];
    List<String> date = <String>[];
    List<String> time = <String>[];
    List<String> status = <String>[];
    List<String> ORGAN = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/ViewOrganrequest/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        date.add(arr[i]['date'].toString());
        time.add(arr[i]['time'].toString());
        status.add(arr[i]['status'].toString());
        ORGAN.add(arr[i]['ORGAN'].toString());
      }

      setState(() {
        id_ = id;
        date_ = date;
        time_ = time;
        status_ = status;
        ORGAN_ = ORGAN;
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
          leading: BackButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            },
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(widget.title),
        ),
        body: ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: id_.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                color: Colors.blueAccent, // Card background color
                elevation: 8, // Slight elevation for card shadow
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Rounded corners for the card
                ),
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Date: ${date_[index]}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.white, // White text color for visibility
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Time: ${time_[index]}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70, // Light gray text for non-primary info
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Status: ${status_[index]}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Organ: ${ORGAN_[index]}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                      SizedBox(height: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          primary: Colors.blue[900], // Dark blue button color
                          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () async {
                          SharedPreferences sh = await SharedPreferences.getInstance();
                          String url = sh.getString('url').toString();
                          String lid = sh.getString('lid').toString();

                          final urls = Uri.parse('$url/Sendrequest/');
                          try {
                            final response = await http.post(urls, body: {
                              'lid': lid,
                              'oid': id_[index]
                            });
                            if (response.statusCode == 200) {
                              String status = jsonDecode(response.body)['status'];
                              if (status == 'ok') {
                                Fluttertoast.showToast(msg: 'Sent Successfully');
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => HomePage()),
                                );
                              } else {
                                Fluttertoast.showToast(msg: 'Send Failed');
                              }
                            } else {
                              Fluttertoast.showToast(msg: 'Network Error');
                            }
                          } catch (e) {
                            Fluttertoast.showToast(msg: e.toString());
                          }
                        },
                        child: Text("Send Request", style: TextStyle(fontSize: 16)),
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
