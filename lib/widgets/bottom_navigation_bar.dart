import 'package:bmi_app/data/mage_calculate_bmi.dart';
import 'package:flutter/material.dart';

class BottomNavigationBarWidget extends StatefulWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  State<BottomNavigationBarWidget> createState() => _BottomNavigationBarWidgetState();
}

class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget> {
  bool isMale = true;
  double height = 60;
  int age = 20;
  int weight = 60;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      color: Color(0xffE83D67),
      height: 100,
      onPressed: () {
        print(isMale);
        print(height);
        print(weight);
        print(age);
        Navigator.of(context).pushNamed("ResultScreen",
            arguments: CalculateBMI(
                isMale: isMale, height: height, age: age, weight: weight));
      },
      child: Text(
        'Calculate',
        style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xffFFFFFF)),
      ),
    );
  }
}
