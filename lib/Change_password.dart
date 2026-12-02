
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'login.dart';
// void main() {
//   runApp(const MyChangePassword());
// }
//
// class MyChangePassword extends StatelessWidget {
//   const MyChangePassword({super.key});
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
//       home: const MyChangePasswordPage(title: 'ChangePassword'),
//     );
//   }
// }
//
// class MyChangePasswordPage extends StatefulWidget {
//   const MyChangePasswordPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<MyChangePasswordPage> createState() => _MyChangePasswordPageState();
// }
//
// class _MyChangePasswordPageState extends State<MyChangePasswordPage> {
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     TextEditingController oldpasswordController= new TextEditingController();
//     TextEditingController newpasswordController= new TextEditingController();
//     TextEditingController confirmpasswordController= new TextEditingController();
//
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
//                   controller: oldpasswordController,
//                   decoration: InputDecoration(border: OutlineInputBorder(),label: Text("Old Password")),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: newpasswordController,
//                   decoration: InputDecoration(border: OutlineInputBorder(),label: Text("New Password")),
//                 ),
//               ),      Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: confirmpasswordController,
//                   decoration: InputDecoration(border: OutlineInputBorder(),label: Text("Confirm Password")),
//                 ),
//               ),
//
//               ElevatedButton(
//                 onPressed: () async {
//
//                   String oldp= oldpasswordController.text.toString();
//                   String newp= newpasswordController.text.toString();
//                   String conp= confirmpasswordController.text.toString();
//
//
//
//                   SharedPreferences sh = await SharedPreferences.getInstance();
//                   String url = sh.getString('url').toString();
//                   String lid = sh.getString('lid').toString();
//
//                   final urls = Uri.parse('$url/myapp/user_changepassword/');
//                   try {
//                     final response = await http.post(urls, body: {
//                       'oldpassword':oldp,
//                       'newpassword':oldp,
//                       'confirmpassword':oldp,
//
//
//
//                     });
//                     if (response.statusCode == 200) {
//                       String status = jsonDecode(response.body)['status'];
//                       if (status=='ok') {
//                         Fluttertoast.showToast(msg: 'Password Changed Successfully');
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => MyLoginPage(title: 'Login',)));
//                       }else {
//                         Fluttertoast.showToast(msg: 'Incorrect Password');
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
//                 child: Text("ChangePassword"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';
import 'login.dart';
import 'temp/pages/home_page.dart';

void main() {
  runApp(const MyChangePassword());
}

class MyChangePassword extends StatelessWidget {
  const MyChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ChangePassword',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const MyChangePasswordPage(title: 'ChangePassword'),
    );
  }
}

class MyChangePasswordPage extends StatefulWidget {
  const MyChangePasswordPage({super.key, required this.title});

  final String title;

  @override
  State<MyChangePasswordPage> createState() => _MyChangePasswordPageState();
}

class _MyChangePasswordPageState extends State<MyChangePasswordPage> {
  final TextEditingController oldpasswordController = TextEditingController();
  final TextEditingController newpasswordController = TextEditingController();
  final TextEditingController confirmpasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(widget.title),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Card(
              color: Colors.blue[400], // Light blue color for the card
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12), // Rounded corners
              ),
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
              elevation: 10, // Adds shadow effect
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: TextField(
                        controller: oldpasswordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text("Old Password"),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: TextField(
                        controller: newpasswordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text("New Password"),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: TextField(
                        controller: confirmpasswordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text("Confirm Password"),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        String oldp = oldpasswordController.text.trim();
                        String newp = newpasswordController.text.trim();
                        String conp = confirmpasswordController.text.trim();

                        if (oldp.isEmpty || newp.isEmpty || conp.isEmpty) {
                          Fluttertoast.showToast(msg: 'All fields are required');
                          return;
                        }

                        if (newp != conp) {
                          Fluttertoast.showToast(msg: 'New password and confirm password do not match');
                          return;
                        }

                        SharedPreferences sh = await SharedPreferences.getInstance();
                        String url = sh.getString('url').toString();
                        String lid = sh.getString('lid').toString();

                        final urls = Uri.parse('$url/user_changepassword/');
                        try {
                          final response = await http.post(urls, body: {
                            'oldpassword': oldp,
                            'newpassword': newp,
                            'confirmpassword': conp,
                            'lid': lid,
                          });

                          if (response.statusCode == 200) {
                            String status = jsonDecode(response.body)['status'];
                            if (status == 'ok') {
                              Fluttertoast.showToast(msg: 'Password Changed Successfully');
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => HomePage()),
                              );
                            } else {
                              Fluttertoast.showToast(msg: 'Incorrect Old Password');
                            }
                          } else {
                            Fluttertoast.showToast(msg: 'Network Error');
                          }
                        } catch (e) {
                          Fluttertoast.showToast(msg: e.toString());
                        }
                      },
                      child: Text("Change Password"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}



