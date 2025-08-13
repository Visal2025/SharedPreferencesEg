import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StringStoring extends StatefulWidget {
  const StringStoring({super.key});

  @override
  State<StringStoring> createState() => _StringStoringState();
}

class _StringStoringState extends State<StringStoring> {
  String name='';

  void initState(){
    super.initState();
    loadName();
  }

  loadName() async {
    SharedPreferences prefs=await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('name')?? "No name saved";
    });
  }

  saveName(String name) async {
    SharedPreferences prefs=await SharedPreferences.getInstance();
    setState(() {
      prefs.setString('name',name);
      });
    loadName();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Storing String"),backgroundColor: Colors.blue),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Text("Saved Name:$name"),
            SizedBox(height: 20),

            SizedBox(
              height: 60,
              width: 300,
              child: TextField(
                onChanged: (val){
                  name=val;
                  saveName(name);
                },
              decoration: InputDecoration
              (labelText: "Enter Your name",border: OutlineInputBorder()))),
        
          ],
        ),
      ),
    );
  }
}