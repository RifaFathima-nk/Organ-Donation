

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:organ_donation/add_organs.dart';
import 'package:organ_donation/send_complaints.dart';
import 'package:organ_donation/send_feedback.dart';
import 'package:organ_donation/send_review.dart';
import 'package:organ_donation/view_donationstatus.dart';
import 'package:organ_donation/view_hospital.dart';
import 'package:organ_donation/view_organrequest.dart';
import 'package:organ_donation/view_organs.dart';
import 'package:organ_donation/view_profile.dart';
import 'package:organ_donation/view_reply.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';


void main() {
  runApp(const OldHomePage());
}

class OldHomePage extends StatelessWidget {
  const OldHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const OldHomePagePage(title: 'Home'),
    );
  }
}

class OldHomePagePage extends StatefulWidget {
  const OldHomePagePage({super.key, required this.title});

  final String title;

  @override
  State<OldHomePagePage> createState() => _OldHomePagePageState();
}

class _OldHomePagePageState extends State<OldHomePagePage> {


  // _OldHomePagePageState() {
  //   view_notification();
  // }

  List<String> id_ = <String>[];
  List<String> name_= <String>[];
  List<String> department_= <String>[];
  List<String> gender_= <String>[];
  List<String> place_= <String>[];
  List<String> phone_= <String>[];
  List<String> photo_= <String>[];


  Future<void> view_notification() async {
    List<String> id = <String>[];
    List<String> name = <String>[];
    List<String> department = <String>[];
    List<String> gender = <String>[];
    List<String> place = <String>[];
    List<String> phone = <String>[];
    List<String> photo = <String>[];


    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String url = '$urls/myapp/user_viewdoctors/';

      var data = await http.post(Uri.parse(url), body: {


      });
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['Id'].toString());
        name.add(arr[i]['Name']);
        department.add(arr[i]['Department']);
        gender.add(arr[i]['Gender']);
        place.add(arr[i]['Place']);
        phone.add(arr[i]['Phone']);
        photo.add(urls+ arr[i]['Photo']);

      }

      setState(() {
        id_ = id;
        name_ = name;
        department_ = department;
        gender_ = gender;
        place_ = place;
        phone_ = phone;
        photo_ =  photo;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      //there is error during converting file image to base64 encoding.
    }
  }







  String uname_="";
  String email_="";
  String uphoto_="";


  _OldHomePagePageState()
  {

    a();
    view_notification();

  }

  a()
  async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String name = sh.getString('name').toString();
    String email = sh.getString('email').toString();
    String photo = sh.getString('photo').toString();


    setState(() {
      uname_=name;
      email_=email;
      uphoto_=photo;

    });


  }


  TextEditingController unameController = new TextEditingController();
  TextEditingController passController = new TextEditingController();

  @override
  Widget build(BuildContext context) {

    return WillPopScope(
      onWillPop: () async{ return true; },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 18, 82, 98),

          title: Text(widget.title),
        ),
        body:
        GridView.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 210,
                childAspectRatio: 10/10,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,

            ),
            padding: const EdgeInsets.all(8.0),

            itemCount: name_.length,
            itemBuilder: (BuildContext ctx, index) {
              return Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: Color.fromARGB(255, 18, 82, 98),
                    borderRadius: BorderRadius.circular(15)),
                child:  Column(
                    children: [
                      SizedBox(height: 5.0),
                      InkWell(
                        onTap: () async {
                          final pref =await SharedPreferences.getInstance();
                                    pref.setString("did", id_[index]);
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(builder: (context) => ViewSchedule()),);
                                    },
                        child: CircleAvatar(
                        radius: 50,backgroundImage: NetworkImage(photo_[index])),
                        ),
                      // SizedBox(height: 5.0),
                       // CircleAvatar(radius: 50,backgroundImage: NetworkImage(photo_[index])),
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(1),
                            child: Text(name_[index],style: TextStyle(color: Colors.white,fontSize: 18)),
                          ),],
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(2),
                            child: Text(department_[index],style: TextStyle(color: Colors.white)),
                          ),],
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(1),
                            child: Text(phone_[index],style: TextStyle(color: Colors.white)),
                          ),
                          ],
                      ),
                      //     // Padding(
                      //     //   padding: EdgeInsets.all(5),
                      //     //   child:  ElevatedButton(
                      //     //     onPressed: () async {
                      //     //
                      //     //       final pref =await SharedPreferences.getInstance();
                      //     //       pref.setString("did", id_[index]);
                      //     //
                      //     //       Navigator.push(
                      //     //         context,
                      //     //         MaterialPageRoute(builder: (context) => ViewSchedule()),
                      //     //       );
                      //     //
                      //     //
                      //     //
                      //     //
                      //     //     },
                      //     //     child: Text("Schedule"),
                      //     //   ),
                      //     // ),
                      //   ],
                      // ),

                    ]
                )
              );
            }),

        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
               DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 18, 82, 98),
                ),
                child:
                Column(children: [

                  Text(
                    'CliniSync',
                    style: TextStyle(fontSize: 20,color: Colors.white),

                  ),
                  CircleAvatar(radius: 29,backgroundImage: NetworkImage(uphoto_)),
                  Text(uname_,style: TextStyle(color: Colors.white)),
                  Text(email_,style: TextStyle(color: Colors.white)),



                ])


                ,
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('Home'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => OldHomePage(),));
                },
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('ViewProfile'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ViewProfilePage(title: ""),));
                },
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('AddOrgans'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => MyOrganPage(title: 'Organ',),));
                },
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('ViewOrgans'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ViewOrgan(),));
                },
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('ViewHospital'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ViewHospital(),));
                },
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('ViewOrganRequest'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ViewOrganrequestPage(title: '',),));
                },
              ),
              // ListTile(
              //   leading: Icon(Icons.home),
              //   title: const Text('ViewDonationStatus'),
              //   onTap: () {
              //     Navigator.pop(context);
              //     Navigator.push(context, MaterialPageRoute(builder: (context) => Viewdonationstatus(title: '',),));
              //   },
              // ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('SendComplaints'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => MyComplaintPage(title: '',),));
                },
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('viewReply'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ViewReplyPage(title: '',),));
                },
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('SendReview'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SendRating(title: '',),));
                },
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('SendFeedback'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Sendfeedback(),));
                },
              ),
            ],
          ),
        ),





      ),
    );
  }




}
