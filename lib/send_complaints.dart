//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:http/http.dart' as http;
// import 'package:organ_donation/home.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'login.dart';
// void main() {
//   runApp(const ComplaintPage());
// }
//
// class ComplaintPage extends StatelessWidget {
//   const ComplaintPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'ChangePassword',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const ComplaintPage(),
//     );
//   }
// }
//
// class MyComplaintPage extends StatefulWidget {
//   const MyComplaintPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<MyComplaintPage> createState() => _MyComplaintPageState();
// }
//
// class _MyComplaintPageState extends State<MyComplaintPage> {
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     TextEditingController complaintController= new TextEditingController();
//
//     return WillPopScope(
//       onWillPop: () async{ return true; },
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           title: Text(widget.title),
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: complaintController,
//                   decoration: InputDecoration(border: OutlineInputBorder(),label: Text("Complaints")),
//                 ),
//               ),
//
//               ElevatedButton(
//                 onPressed: () async {
//
//                   String complaintp= complaintController.text.toString();
//
//
//
//                   SharedPreferences sh = await SharedPreferences.getInstance();
//                   String url = sh.getString('url').toString();
//                   String lid = sh.getString('lid').toString();
//
//                   final urls = Uri.parse('$url/Sendcomplaints/');
//                   try {
//                     final response = await http.post(urls, body: {
//                       'complaint':complaintp,
//                       'lid':lid,
//
//                     });
//                     if (response.statusCode == 200) {
//                       String status = jsonDecode(response.body)['status'];
//                       if (status=='ok') {
//                         Fluttertoast.showToast(msg: 'Send Successfully');
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => HomeNewPage(title: '',)));
//                       }else {
//                         Fluttertoast.showToast(msg: 'Send failed');
//                       }
//                     }
//                     else {
//                       Fluttertoast.showToast(msg: 'Network Error');
//                     }
//                   }
//                   catch (e){
//                     Fluttertoast.showToast(msg: e.toString());
//                   }
//
//                 },
//                 child: Text("send"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
//



import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';
import 'temp/pages/home_page.dart';

void main() {
  runApp(const ComplaintPage());
}

class ComplaintPage extends StatelessWidget {
  const ComplaintPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ChangePassword',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const MyComplaintPage(title: 'Submit Complaint'),
    );
  }
}

class MyComplaintPage extends StatefulWidget {
  const MyComplaintPage({super.key, required this.title});

  final String title;

  @override
  State<MyComplaintPage> createState() => _MyComplaintPageState();
}

class _MyComplaintPageState extends State<MyComplaintPage> {
  @override
  Widget build(BuildContext context) {
    TextEditingController complaintController = TextEditingController();

    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(16),
                child: Card(
                  elevation: 8,
                  color: Colors.blue, // Set card color to blue
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Complaint Details',
                          style: Theme.of(context).textTheme.headline6?.copyWith(
                            color: Colors.white, // Change text color to white
                          ),
                        ),
                        SizedBox(height: 16),
                        TextField(
                          controller: complaintController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Enter Your Complaint',
                            labelStyle: TextStyle(color: Colors.white), // White label text
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white), // White focused border
                            ),
                          ),
                          style: TextStyle(color: Colors.white), // White text color
                          maxLines: 5,
                        ),
                        SizedBox(height: 16),
                        Center(
                          child: ElevatedButton(
                            onPressed: () async {
                              String complaintp =
                              complaintController.text.toString();

                              SharedPreferences sh =
                              await SharedPreferences.getInstance();
                              String url = sh.getString('url').toString();
                              String lid = sh.getString('lid').toString();

                              final urls = Uri.parse('$url/Sendcomplaints/');
                              try {
                                final response =
                                await http.post(urls, body: {
                                  'complaint': complaintp,
                                  'lid': lid,
                                });

                                if (response.statusCode == 200) {
                                  String status =
                                  jsonDecode(response.body)['status'];
                                  if (status == 'ok') {
                                    Fluttertoast.showToast(
                                        msg: 'Sent Successfully');
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => HomePage(

                                          ),
                                        ));
                                  } else {
                                    Fluttertoast.showToast(
                                        msg: 'Send failed');
                                  }
                                } else {
                                  Fluttertoast.showToast(msg: 'Network Error');
                                }
                              } catch (e) {
                                Fluttertoast.showToast(msg: e.toString());
                              }
                            },
                            child: Text("Send Complaint",style: TextStyle(color: Colors.black)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
