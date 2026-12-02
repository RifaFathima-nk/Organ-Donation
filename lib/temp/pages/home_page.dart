import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:organ_donation/Change_password.dart';
import 'package:organ_donation/add_organs.dart';
import 'package:organ_donation/send_complaints.dart';
import 'package:organ_donation/send_feedback.dart';
import 'package:organ_donation/send_review.dart';
import 'package:organ_donation/view_hospital.dart';
import 'package:organ_donation/view_organrequest.dart';
import 'package:organ_donation/view_organs.dart';
import 'package:organ_donation/view_reply.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../view_profile.dart';
import '../auth/auth_page_check.dart';
import 'bottom_nav.dart';

void main() {

  runApp(const HomeNew());
}

class HomeNew extends StatelessWidget {
  const HomeNew({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home',
      theme: ThemeData(
        colorScheme:
        ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    _send_data();
    super.initState();
  }
  List images = [
    'assets/grid/a.png',
    'assets/grid/b.png',
    'assets/grid/c.png',
    'assets/grid/d.png',
    'assets/grid/e.png',
    'assets/grid/f.png',
    'assets/grid/g.png',
    'assets/grid/h.png',
    'assets/grid/i.png',
  ];
  String name_="";
  String dob_="";
  String gender_="";
  String bloodgroup_="";
  String email_="";
  String phone_="";
  String place_="";
  String post_="";
  String pin_="";
  String state_="";
  String district_="";
  String photo_="";

  void _send_data() async{



    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    String img = sh.getString('img_url').toString();

    final urls = Uri.parse('$url/ViewProfile/');
    try {
      final response = await http.post(urls, body: {
        'lid':lid



      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status=='ok') {
          String name=jsonDecode(response.body)['name'].toString();
          String dob=jsonDecode(response.body)['dob'].toString();
          String gender=jsonDecode(response.body)['gender'].toString();
          String bloodgroup=jsonDecode(response.body)['blood_group'].toString();
          String email=jsonDecode(response.body)['email'].toString();
          String phone=jsonDecode(response.body)['phone_No'].toString();
          String place=jsonDecode(response.body)['place'].toString();
          String post=jsonDecode(response.body)['post'].toString();
          String pin=jsonDecode(response.body)['pin'].toString();
          String state=jsonDecode(response.body)['state'].toString();
          String district=jsonDecode(response.body)['district'].toString();
          String photo=img+jsonDecode(response.body)['photo'].toString();

          setState(() {

            name_= name;
            dob_= dob;
            gender_= gender;
            bloodgroup_= bloodgroup;
            email_= email;
            phone_= phone;
            place_= place;
            post_= post;
            pin_= pin;
            district_= district;
            state_= state;
            photo_= photo;
          });





        }else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      }
      else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    }
    catch (e){
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   // title: Text('Home'),
      //   automaticallyImplyLeading: false,
      // ),
      body: Column(
        children: [
          // header
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 40, 10, 0),
            child: Container(
              height: 200,
              width: double.maxFinite,
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 73, 111, 235),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(22),
                  top: Radius.circular(22),
                ),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 32, 0, 0),
                    child: Text(
                      "Welcome!",
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Image.asset('assets/images/cont1.png'),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Image.asset('assets/images/cont2.png'),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Image.asset('assets/images/cont3.png'),
                  ),
                  Positioned(
                    top: 30,
                    left: 260,
                    right: 0,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(photo_),
                        )),
                  ),
                  Positioned(
                    bottom: 1,
                    right: 293,
                    child: Image.asset('assets/images/block.png'),
                  ),
                  Positioned(
                    bottom: 1,
                    left: 330,
                    child: Image.asset('assets/images/box1.png'),
                  ),
                  Padding(
                      padding: const EdgeInsets.fromLTRB(
                        15,
                        80,
                        20,
                        0,
                      ),
                      child: Text(
                        name_ + "\n \n" + email_,
                        style: GoogleFonts.inter(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      )),
                ],
              ),
            ),
          ),

          //grid view
          Expanded(
            child: GridView(
              padding: const EdgeInsets.only(
                top: 10,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3 / 3.8,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ViewProfilePage(title: '',),));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/profile.jpg',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Profile".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => MyChangePassword()));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/pass.jpg',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Password".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ViewHospital()));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/hospital.jpg',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Hospital".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {

                      Navigator.push(context, MaterialPageRoute(builder: (context) => MyOrganPage(title: 'Organ',),));


                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => ViewActivity(
                      //         title: "Activity",
                      //       ),
                      //     ));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/addorgn.jpg',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "AddOrgan".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => MyComplaintPage(title: 'Organ',),));

                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => ViewReplyPage(
                      //         title: "View Complaint",
                      //       ),
                      //     ));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/complaint.png',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Complaints".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Sendreview(),));
                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => ViewActivity(
                      //         title: "Activity",
                      //       ),
                      //     ));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/review.jpg',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Review".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ViewOrgan(),));

                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => ViewActivity(
                      //         title: "Activity",
                      //       ),
                      //     ));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/orgaan.jpg',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Organ".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ViewOrganrequest(),));

                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => ViewActivity(
                      //         title: "Activity",
                      //       ),
                      //     ));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/request.png',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Request".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ViewReply(),));

                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => ViewActivity(
                      //         title: "Activity",
                      //       ),
                      //     ));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/reply.png',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Reply".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Sendfeedback(),));


                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => ViewActivity(
                      //         title: "Activity",
                      //       ),
                      //     ));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/feed.jpg',
                              // width: 100,
                              // height:100,
                              scale: 0.1,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Feedback".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AuthPageCheck(),
                        ),
                      );
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 60,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(40, 158, 158, 158),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/logoutimg.jpg',
                              scale: 0.7,
                            ),
                          ),
                          // SizedBox(
                          //   height: 15,
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 0,
                            ),
                            child: Text(
                              "Logout".toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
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
        ],
      ),
    );
  }

}
