import 'package:flutter/material.dart';
import 'package:organ_donation/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});



  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  TextEditingController ipaddress=new TextEditingController();




  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(


        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(controller: ipaddress,decoration: InputDecoration(border: OutlineInputBorder(),labelText: "ipaddress"),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                senddata();
              }, child: Text("connect")),
            )


          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }

  void senddata() async{
    String ip = ipaddress.text;
    SharedPreferences sh = await SharedPreferences.getInstance();
    sh.setString("url", "http://"+ip+":8000/myapp");
    sh.setString("img_url","http://"+ip+":8000");
    Navigator.push(context,MaterialPageRoute(
      builder: (context) => MyLoginPage(title: '',),));

  }
  String? Validate(String value)
  {
  if(value.isEmpty){
    return 'please enter a IP';
  }
  return null;
  }
}
