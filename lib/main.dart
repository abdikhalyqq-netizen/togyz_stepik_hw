import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => ColorModel(), child: MyApp()),
  );
}

class ColorModel extends ChangeNotifier {
  bool isOn = true;
  int colorIndex = 0;

  List<Color> rainbowColors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.cyan,
    Colors.blue,
    Colors.purple,
  ];

  Color get currentColor => rainbowColors[colorIndex];

  void changeColor(bool value) {
    isOn = value;
    colorIndex = (colorIndex + 1) % rainbowColors.length;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ColorModel>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: AnimatedDefaultTextStyle(
          duration: Duration(milliseconds: 500),
          style: TextStyle(fontSize: 20, color: model.currentColor),
          child: Text('Homework Provider'),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBox(),

            SizedBox(height: 15),

            Switch(
              value: model.isOn,
              onChanged: (value) {
                context.read<ColorModel>().changeColor(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedBox extends StatelessWidget {
  AnimatedBox({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ColorModel>();

    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      width: 150,
      height: 150,
      color: model.currentColor,
    );
  }
}
