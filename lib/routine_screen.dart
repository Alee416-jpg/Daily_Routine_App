import 'package:flutter/material.dart';

class RoutineScreen extends StatelessWidget {
  const RoutineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
      leading: Icon(Icons.menu,color: Color(0xff007dff),),
      title:Text("Routine App",style: TextStyle(fontSize: 22),),
      backgroundColor: Color(0xffF8F9FA)
    ),
    body:const Center(child: Text("routine app")),
    );
  }
}
