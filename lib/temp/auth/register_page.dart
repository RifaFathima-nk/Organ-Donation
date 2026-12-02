// import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io';

import 'package:date_picker_plus/date_picker_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:organ_donation/temp/services/functions/user_data_store.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart%20';
import 'package:intl/intl.dart';
import 'dart:convert';

import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_page_check.dart';
import 'intro_page.dart';
class RegisterPage extends StatefulWidget {
  final VoidCallback showSignUpPage;
  const RegisterPage({super.key, required this.showSignUpPage});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool isObscure = true;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _confromPasswordController = TextEditingController();
  final _yearController = TextEditingController();

  TextEditingController nameController = new TextEditingController();
  TextEditingController dobController = new TextEditingController();
  TextEditingController emailController = new TextEditingController();
  TextEditingController phoneController = new TextEditingController();
  TextEditingController placeController = new TextEditingController();
  TextEditingController postController = new TextEditingController();
  TextEditingController pinController = new TextEditingController();
  TextEditingController districtController = new TextEditingController();
  TextEditingController stateController= new TextEditingController();
  TextEditingController blood_groupController= new TextEditingController();
  TextEditingController passwordController = new TextEditingController();
  TextEditingController cpController = new TextEditingController();
  final _formkey = GlobalKey<FormState>();

  //check passoword same or not
  bool checkPassowrd() {
    if (_passwordController.text.trim() ==
        _confromPasswordController.text.trim()) {
      return true;
    } else {
      return false;
    }
  }

  //method to create account
  Future signUp() async {
    try {
      if (checkPassowrd()) {
        UserCredential userCredential =
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        User? user = userCredential.user;
        if (user != null) {
          await storeUserData(
            _nameController.text.trim(),
            _yearController.text.trim(),
            _emailController.text.trim(),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text("Password is Incorrect"),
            duration: const Duration(seconds: 3),
            backgroundColor: Colors.red[200],
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message.toString()),
          duration: const Duration(seconds: 3),
          backgroundColor: Colors.red[200],
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(12),
            ),
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _confromPasswordController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: ()async{

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const IntroScreen(),
          ),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: SingleChildScrollView(
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height*0.9,
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(90, 20, 0, 0),
                        child: Image.asset('assets/images/grad2.png'),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 0, 100, 0),
                        child: Image.asset('assets/images/grad1.png'),
                      ),
                      Positioned(
                        top: 40,
                        left: 130,
                        child: Text(
                          'Organ Donation',
                          style: GoogleFonts.lato(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: Colors.deepPurple[500],
                          ),
                        ),
                      ),

                      //container
                      Positioned(
                        top: 100,
                        left: 10,
                        right: 10,
                        bottom: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                                  child: Image.asset('assets/images/signup.png'),
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                Text(
                                  "Create an account to continue!",
                                  style: GoogleFonts.lato(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                if (_selectedImage != null) ...{
                                  InkWell(
                                    child: CircleAvatar(
                                      radius: 70.0, // Adjust the radius as needed
                                      backgroundImage: FileImage(_selectedImage!),
                                    ),

                                    onTap: _checkPermissionAndChooseImage,
                                    borderRadius: BorderRadius.all(Radius.circular(50)),
                                  ),
                                } else ...{

                                  InkWell(
                                    onTap: _checkPermissionAndChooseImage,
                                    child: Column(

                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(bottom: 15),
                                          child: CircleAvatar(
                                            backgroundImage: NetworkImage(
                                                'https://cdn.pixabay.com/photo/2017/11/10/05/24/select-2935439_1280.png'),
                                            radius: 70,
                                            child: Padding(
                                              padding: const EdgeInsets.only(top: 90),
                                              child: Text('Select Image'),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                },
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please Fill';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: nameController,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Full Name ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),

                                //email textfield
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: emailController,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Email ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: phoneController,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Phone ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                  height: 20,
                                ),
                                Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    readOnly: true,
                                    cursorColor: Colors.white,
                                    controller: dobController,
                                    onTap: (){
                                      showDialog(context: context, builder: (context) {
                                        return AlertDialog(
                                          actions: [
                                            SizedBox(
                                              width: 300,
                                              height: 400,
                                              child: DatePicker(
                                                minDate: DateTime(1888, 1, 1),
                                                maxDate: DateTime(2023, 12, 31),
                                                onDateSelected: (value) {
                                                  print(value);
                                                  String formattedDate = DateFormat('yyyy-MM-dd').format(value);

                                                  DateTime today = DateTime.now();
                                                  int age = today.year - value.year;
                                                  if (today.month < value.month || (today.month == value.month && today.day < value.day)) {
                                                    age--;
                                                  }

                                                  if (age >= 18) {
                                                    print('The person is 18 years or older.');
                                                    dobController.text=formattedDate;
                                                  } else {
                                                    print('The person is under 18 years old.');
                                                    dobController.text="";
                                                    Fluttertoast.showToast(msg: "The person is under 18 years old.");
                                                  }

                                                  Navigator.pop(context);

                                                  // Handle selected date
                                                },
                                              ),
                                            ),
                                          ],
                                        );
                                      },);
                                    },
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Dob ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                  height: 20,
                                ),

                                RadioListTile(value: "Male", groupValue: gender, onChanged: (value) { setState(() {gender="Male";}); },title: Text("Male"),),
                                RadioListTile(value: "Female", groupValue: gender, onChanged: (value) { setState(() {gender="Female";}); },title: Text("Female"),),
                                RadioListTile(value: "Other", groupValue: gender, onChanged: (value) { setState(() {gender="Other";}); },title: Text("Other"),),

                                const SizedBox(
                                  height: 20,
                                ),

                                Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: placeController,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Place ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                  Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: postController,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Post ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                  Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: pinController,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Pin ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                  Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: districtController,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " District ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),
                                 const SizedBox(
                                  height: 20,
                                ),
                                  Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: stateController,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " State ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),
                                 const SizedBox(
                                  height: 20,
                                ),
                                  Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: blood_groupController,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Blood Group ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                  height: 20,
                                ),


                                //password textfield
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Field Empty';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: _passwordController,
                                    obscureText: isObscure,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Password ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            isObscure = !isObscure;
                                          });
                                        },
                                        icon: Icon(
                                          isObscure
                                              ? Icons.lock
                                              : Icons
                                                  .no_encryption_gmailerrorred_rounded,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),

                                //password textfield
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 20),
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!=_passwordController.text) {
                                        return 'Password Donot Match';
                                      }
                                      if (value!.isEmpty) {
                                        return 'Please fill';
                                      }
                                      return null; // Return null if the input is valid
                                    },
                                    cursorColor: Colors.white,
                                    controller: _confromPasswordController,
                                    obscureText: isObscure,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0.8,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.purpleAccent,
                                          width: 0.8,
                                        ),
                                      ),
                                      labelText: " Confirm Password ",
                                      labelStyle: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            isObscure = !isObscure;
                                          });
                                        },
                                        icon: Icon(
                                          isObscure
                                              ? Icons.lock
                                              : Icons
                                                  .no_encryption_gmailerrorred_rounded,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                //login Button
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height:20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: GestureDetector(
                    onTap: (){
                      if(_formkey.currentState!.validate()) {
                        _send_data();
                      }
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/ic_button.png',
                        ),
                        Text(
                          "Sign Up",
                          style: GoogleFonts.inter(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      style: GoogleFonts.inter(
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                      onTap: widget.showSignUpPage,
                      child: Text(
                        "Login",
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
  File? _selectedImage;
  String? _encodedImage;
  Future<void> _chooseAndUploadImage() async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
        _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
        photo = _encodedImage.toString();
      });
    }
  }

  Future<void> _checkPermissionAndChooseImage() async {
    final PermissionStatus status = await Permission.mediaLibrary.request();
    if (status.isGranted) {
      _chooseAndUploadImage();
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          title: const Text('Permission Denied'),
          content: const Text(
            'Please go to app settings and grant permission to choose an image.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  String photo = '';
  String gender = "Male";

  void _send_data() async {
    String uname = nameController.text;
    String dob = dobController.text;
    String email = emailController.text;
    String phone = phoneController.text;
    String place = placeController.text;
    String post = postController.text;
    String pin = pinController.text;
    String district = districtController.text;
    String password = _passwordController.text;
    String confirmpassword = _confromPasswordController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();

    final urls = Uri.parse('$url/Usersignup/');
    try {
      final response = await http.post(urls, body: {
        "photo":photo,
        "name":uname,
        "email":email,
        "dob":dob,
        "password":password,
        "confirmpassword":confirmpassword,
        "phone_No":phone,
        "place":place,
        "pin":pin,
        "post":post,
        "state":stateController.text,
        "district":district,
        "gender":gender,
        "blood_group":blood_groupController.text,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Registration Successfull');
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AuthPageCheck(),
            ),
          );
        } else if (status == 'no') {
          Fluttertoast.showToast(msg: 'Email Already Exists');
        } else if (status == 'invalid') {
          Fluttertoast.showToast(msg: 'invalid password');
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
