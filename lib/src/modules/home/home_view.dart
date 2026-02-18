import 'package:flutter/material.dart';
import 'package:teste_tutorial_coach/src/core/extensions/navigation_extension.dart';

class HomeViewPage extends StatefulWidget {
  const HomeViewPage({super.key});

  @override
  HomeViewPageState createState() => HomeViewPageState();
}

class HomeViewPageState extends State<HomeViewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                context.pushNamed('/tutorial_coach_mark');
              },
              child: Text('Ir até tutorial'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.pushNamed('/tutorial');
              },
              child: Text('Ir até tutorial Coach Mark'),
            ),
          ],
        ),
      ),
    );
  }
}
