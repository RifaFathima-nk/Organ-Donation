//
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:http/http.dart' as http;
// import 'package:organ_donation/home.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'main.dart';
//
//
// void main() {
//   runApp(const Sendfeedback());
// }
//
// class Sendfeedback extends StatelessWidget {
//   const Sendfeedback({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Login',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const SendfeedbackPage(title: 'Login'),
//     );
//   }
// }
//
// class SendfeedbackPage extends StatefulWidget {
//   const SendfeedbackPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<SendfeedbackPage> createState() => _SendfeedbackPageState();
// }
//
// class _SendfeedbackPageState extends State<SendfeedbackPage> {
//
//
//   TextEditingController feedbackcontrller = new TextEditingController();
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     return WillPopScope(
//       onWillPop: () async{ return true; },
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//           title: Text(widget.title),
//         ),
//
//
//         body: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: feedbackcontrller,
//                   decoration: InputDecoration(border: OutlineInputBorder(),label: Text("feedback")),
//                 ),
//               ),
//
//
//               ElevatedButton(
//                 onPressed: () {
//
//                   _send_data();
//
//
//                 },
//                 child: Text("Send"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//
//   void _send_data() async{
//
//
//     String feedback=feedbackcontrller.text;
//
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     final urls = Uri.parse('$url/Sendfeedback/');
//     try {
//       final response = await http.post(urls, body: {
//         'feedback':feedback,
//         'lid':lid
//
//
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//
//           Fluttertoast.showToast(msg: 'Feedback sent');
//
//           Navigator.push(context, MaterialPageRoute(
//             builder: (context) =>HomeNewPage(title: "Home"),));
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
//
// }




import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:organ_donation/home.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'temp/pages/home_page.dart';

void main() {
  runApp(const Sendfeedback());
}

class Sendfeedback extends StatelessWidget {
  const Sendfeedback({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const SendfeedbackPage(title: 'Login'),
    );
  }
}

class SendfeedbackPage extends StatefulWidget {
  const SendfeedbackPage({super.key, required this.title});

  final String title;

  @override
  State<SendfeedbackPage> createState() => _SendfeedbackPageState();
}

class _SendfeedbackPageState extends State<SendfeedbackPage> {
  TextEditingController feedbackcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Card containing the feedback input and button with blue background
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.blue, // Set background color to blue
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        // Feedback text field
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: TextField(
                            controller: feedbackcontroller,
                            style: TextStyle(color: Colors.white), // Set text color to white for readability
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: "Feedback",
                              hintText: "Enter your feedback here",
                              labelStyle: TextStyle(color: Colors.white), // Label color white
                              hintStyle: TextStyle(color: Colors.white), // Hint color white
                            ),
                          ),
                        ),
                        // Send button with adjusted style
                        ElevatedButton(
                          onPressed: () {
                            _send_data();
                          },
                          style: ElevatedButton.styleFrom(
                            primary: Colors.white, // Blue button color
                            onPrimary: Colors.white, // Text color of the button
                          ),
                          child: Text("Send",style: TextStyle(color: Colors.black)),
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

  void _send_data() async {
    String feedback = feedbackcontroller.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    final urls = Uri.parse('$url/Sendfeedback/');
    try {
      final response = await http.post(urls, body: {
        'feedback': feedback,
        'lid': lid,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Feedback sent');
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

