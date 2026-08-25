import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

int heavyTask(int num) {
  int sum = 0;

  for (int i = 0; i < num; i++) {
    sum = sum + i;
  }
  return sum;
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  int result = 0;
  static const int num = 1000000000;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter compute example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RotationTransition(
              turns: _animationController,
              child: FlutterLogo(size: 100),
            ),

            Text("Result : $result"),

            ElevatedButton(
              onPressed: () {
                result = heavyTask(num);

                setState(() {});
              },
              child: Text('Without compute'),
            ),

            ElevatedButton(
              onPressed: () async {
                result = await compute(heavyTask, num);
                setState(() {});
              },
              child: Text("Compute example"),
            ),

            ElevatedButton(
              onPressed: () {
                result = 0;
                setState(() {});
              },
              child: Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
