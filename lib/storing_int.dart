import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoringInt extends StatefulWidget {
  const StoringInt({super.key});

  @override
  State<StoringInt> createState() => _StoringIntState();
}

class _StoringIntState extends State<StoringInt> {
  int _count = 0;

  void initState(){
  super.initState();
  loadCounter();
}

  loadCounter() async {
    SharedPreferences prefs=await SharedPreferences.getInstance();
    setState(() {
      _count=prefs.getInt('count')?? 0;
    });
  }

  incrementCounter() async{
    SharedPreferences prefs=await SharedPreferences.getInstance();
    setState(() {
      _count++;
    });
    print(_count);
    prefs.setInt('count',_count);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Shared Preferences Example"),backgroundColor: Colors.blue,centerTitle: true),
      body: 
        
         Center(
           child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            
            children: [
              Text("Counter value:$_count"),
              ElevatedButton(onPressed: (){
                incrementCounter();
              }, child: Text("Increment counter")),
            ],
                   ),
         ),
      );
        
      
      
    
  }
}