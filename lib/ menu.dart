import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        leading: Builder(builder: (context)=>IconButton(
          icon: const Icon(Icons.menu),
          onPressed: ()=>Scaffold.of(context).openDrawer(),
        ),),
        title: const Text('my daily routine'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: (){},
          )
        ],
      )
    );
  }
}
