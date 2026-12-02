// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:organ_donation/edit_profile.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewProfile());
// }
//
// class ViewProfile extends StatelessWidget {
//   const ViewProfile({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Profile',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const ViewProfilePage(title: 'View Profile'),
//     );
//   }
// }
//
// class ViewProfilePage extends StatefulWidget {
//   const ViewProfilePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewProfilePage> createState() => _ViewProfilePageState();
// }
//
// class _ViewProfilePageState extends State<ViewProfilePage> {
//
//   _ViewProfilePageState()
//   {
//     _send_data();
//   }
//   @override
//   Widget build(BuildContext context) {
//
//
//
//     return WillPopScope(
//       onWillPop: () async{ return true; },
//       child: Scaffold(
//         appBar: AppBar(
//           leading: BackButton( ),
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           title: Text(widget.title),
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//
//
//               CircleAvatar(radius: 50,backgroundImage: NetworkImage(photo_),),
//               // Image(image: NetworkImage(photo_),height: 200,width: 200,),
//
//               Column(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(name_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(dob_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(gender_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(bloodgroup_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(email_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(phone_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(place_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(post_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(pin_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(state_),
//                   ),
//
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(district_),
//                   ),
//
//                 ],
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   Navigator.push(context, MaterialPageRoute(
//                     builder: (context) => MyEditPage(title: "Edit Profile"),));
//                 },
//                 child: Text("Edit Profile"),
//               ),
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//
//   String name_="";
//   String dob_="";
//   String gender_="";
//   String bloodgroup_="";
//   String email_="";
//   String phone_="";
//   String place_="";
//   String post_="";
//   String pin_="";
//   String state_="";
//   String district_="";
//
//   void _send_data() async{
//
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     String img = sh.getString('img_url').toString();
//
//     final urls = Uri.parse('$url/ViewProfile/');
//     try {
//       final response = await http.post(urls, body: {
//         'lid':lid
//
//
//
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//           String name=jsonDecode(response.body)['name'].toString();
//           String dob=jsonDecode(response.body)['dob'].toString();
//           String gender=jsonDecode(response.body)['gender'].toString();
//           String bloodgroup=jsonDecode(response.body)['blood_group'].toString();
//           String email=jsonDecode(response.body)['email'].toString();
//           String phone=jsonDecode(response.body)['phone_No'].toString();
//           String place=jsonDecode(response.body)['place'].toString();
//           String post=jsonDecode(response.body)['post'].toString();
//           String pin=jsonDecode(response.body)['pin'].toString();
//           String state=jsonDecode(response.body)['state'].toString();
//           String district=jsonDecode(response.body)['district'].toString();
//           String photo=img+jsonDecode(response.body)['photo'].toString();
//
//           setState(() {
//
//             name_= name;
//             dob_= dob;
//             gender_= gender;
//             bloodgroup_= bloodgroup;
//             email_= email;
//             phone_= phone;
//             place_= place;
//             post_= post;
//             pin_= pin;
//             district_= district;
//             state_= state;
//             photo_= photo;
//           });
//
//
//
//
//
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
//   String photo_="";
//
// }






// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:organ_donation/edit_profile.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewProfile());
// }
//
// class ViewProfile extends StatelessWidget {
//   const ViewProfile({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Profile',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const ViewProfilePage(title: 'View Profile'),
//     );
//   }
// }
//
// class ViewProfilePage extends StatefulWidget {
//   const ViewProfilePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewProfilePage> createState() => _ViewProfilePageState();
// }
//
// class _ViewProfilePageState extends State<ViewProfilePage> {
//   _ViewProfilePageState() {
//     _send_data();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         return true;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           leading: BackButton(),
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           title: Text(widget.title),
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//               Center(
//                 child: CircleAvatar(
//                   radius: 70,
//                   backgroundImage: NetworkImage(photo_),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               _buildProfileDetail("Name", name_),
//               _buildProfileDetail("Date of Birth", dob_),
//               _buildProfileDetail("Gender", gender_),
//               _buildProfileDetail("Blood Group", bloodgroup_),
//               _buildProfileDetail("Email", email_),
//               _buildProfileDetail("Phone", phone_),
//               _buildProfileDetail("Place", place_),
//               _buildProfileDetail("Post", post_),
//               _buildProfileDetail("PIN", pin_),
//               _buildProfileDetail("State", state_),
//               _buildProfileDetail("District", district_),
//               const SizedBox(height: 30),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => MyEditPage(title: "Edit Profile"),
//                       ),
//                     );
//                   },
//                   child: const Text("Edit Profile"),
//                   style: ElevatedButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                     textStyle: const TextStyle(fontSize: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     primary: Theme.of(context).colorScheme.primary,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   String name_ = "";
//   String dob_ = "";
//   String gender_ = "";
//   String bloodgroup_ = "";
//   String email_ = "";
//   String phone_ = "";
//   String place_ = "";
//   String post_ = "";
//   String pin_ = "";
//   String state_ = "";
//   String district_ = "";
//   String photo_ = "";
//
//   void _send_data() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     String img = sh.getString('img_url').toString();
//
//     final urls = Uri.parse('$url/ViewProfile/');
//     try {
//       final response = await http.post(urls, body: {
//         'lid': lid,
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           String name = jsonDecode(response.body)['name'].toString();
//           String dob = jsonDecode(response.body)['dob'].toString();
//           String gender = jsonDecode(response.body)['gender'].toString();
//           String bloodgroup = jsonDecode(response.body)['blood_group'].toString();
//           String email = jsonDecode(response.body)['email'].toString();
//           String phone = jsonDecode(response.body)['phone_No'].toString();
//           String place = jsonDecode(response.body)['place'].toString();
//           String post = jsonDecode(response.body)['post'].toString();
//           String pin = jsonDecode(response.body)['pin'].toString();
//           String state = jsonDecode(response.body)['state'].toString();
//           String district = jsonDecode(response.body)['district'].toString();
//           String photo = img + jsonDecode(response.body)['photo'].toString();
//
//           setState(() {
//             name_ = name;
//             dob_ = dob;
//             gender_ = gender;
//             bloodgroup_ = bloodgroup;
//             email_ = email;
//             phone_ = phone;
//             place_ = place;
//             post_ = post;
//             pin_ = pin;
//             district_ = district;
//             state_ = state;
//             photo_ = photo;
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   Widget _buildProfileDetail(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: <Widget>[
//           Text(
//             "$label: ",
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 16,
//               color: Colors.black87,
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 16,
//                 color: Colors.black54,
//               ),
//               textAlign: TextAlign.start,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:organ_donation/edit_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({super.key, required this.title});

  final String title;

  @override
  State<ViewProfilePage> createState() => _ViewProfilePageState();
}

class _ViewProfilePageState extends State<ViewProfilePage> {
  _ViewProfilePageState() {
    _send_data();
  }

  String name_ = "";
  String dob_ = "";
  String gender_ = "";
  String bloodgroup_ = "";
  String email_ = "";
  String phone_ = "";
  String place_ = "";
  String post_ = "";
  String pin_ = "";
  String state_ = "";
  String district_ = "";
  String photo_ = "";

  void _send_data() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    String img = sh.getString('img_url').toString();

    final urls = Uri.parse('$url/ViewProfile/');
    try {
      final response = await http.post(urls, body: {
        'lid': lid,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String name = jsonDecode(response.body)['name'].toString();
          String dob = jsonDecode(response.body)['dob'].toString();
          String gender = jsonDecode(response.body)['gender'].toString();
          String bloodgroup = jsonDecode(response.body)['blood_group']
              .toString();
          String email = jsonDecode(response.body)['email'].toString();
          String phone = jsonDecode(response.body)['phone_No'].toString();
          String place = jsonDecode(response.body)['place'].toString();
          String post = jsonDecode(response.body)['post'].toString();
          String pin = jsonDecode(response.body)['pin'].toString();
          String state = jsonDecode(response.body)['state'].toString();
          String district = jsonDecode(response.body)['district'].toString();
          String photo = img + jsonDecode(response.body)['photo'].toString();

          setState(() {
            name_ = name;
            dob_ = dob;
            gender_ = gender;
            bloodgroup_ = bloodgroup;
            email_ = email;
            phone_ = phone;
            place_ = place;
            post_ = post;
            pin_ = pin;
            district_ = district;
            state_ = state;
            photo_ = photo;
          });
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

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(),
          backgroundColor: Theme
              .of(context)
              .colorScheme
              .primary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: <Widget>[
              // Profile Card with Blue Background
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 10),
                color: Colors.blue,
                // Set the background color to blue
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Avatar Section
                      CircleAvatar(
                        radius: 70,
                        backgroundImage: NetworkImage(photo_),
                      ),
                      const SizedBox(height: 20),

                      // Profile Details
                      _buildProfileDetail("Name", name_),
                      _buildProfileDetail("Date of Birth", dob_),
                      _buildProfileDetail("Gender", gender_),
                      _buildProfileDetail("Blood Group", bloodgroup_),
                      _buildProfileDetail("Email", email_),
                      _buildProfileDetail("Phone", phone_),
                      _buildProfileDetail("Place", place_),
                      _buildProfileDetail("Post", post_),
                      _buildProfileDetail("PIN", pin_),
                      _buildProfileDetail("State", state_),
                      _buildProfileDetail("District", district_),
                    ],
                  ),
                ),
              ),

              // Edit Profile Button
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyEditPage(title: "Edit Profile"),
                      ),
                    );
                  },
                  child: const Text(
                    "Edit Profile",
                    style: TextStyle(color: Colors.black),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                    textStyle: const TextStyle(fontSize: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    primary: Theme
                        .of(context)
                        .colorScheme
                        .primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Text(
            "$label: ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.white, // Set the text color to white for contrast
            ),
          ),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : "N/A", // Show "N/A" if no data
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white, // Set the text color to white for contrast
              ),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}

