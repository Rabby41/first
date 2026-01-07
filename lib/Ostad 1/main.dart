import 'package:first/Ostad%201/Class1.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home:Class1());
  }
}

class HomeActivity extends StatelessWidget {
  const HomeActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(title: Text("MY app"),),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder:(context)=>Activty1()));

        }, child: Text("GO ACTIVITY1",style: TextStyle(color: Colors.black),)),


          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder:(context)=>Activity2()));

          },
              child: Text("GO ACTIVITY2",style: TextStyle(color: Colors.black),)),
          // ElevatedButton(onPressed: (){
          //   Navigator.push(context, MaterialPageRoute(builder: (context)=>Activty1()));
          // }, child: Text("F**"))
          
        ],
      ),

    );
  }
}
class Activty1 extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Activity 1",style: TextStyle(color: Colors.orange),),
      ),
      body: Center(
      child: ElevatedButton(onPressed:(){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Activity2()));
      }, child: Text("GO activity 2 ",style: TextStyle(color: Colors.deepOrangeAccent),)),
      ),


    );
  }
}

class Activity2 extends StatelessWidget {
  const Activity2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Activity 2"),
      ),
      body: Center(
        child: ElevatedButton(onPressed:(){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeActivity()));
        }, child: Text("Home Activity")),
      ),
    );
  }
}


