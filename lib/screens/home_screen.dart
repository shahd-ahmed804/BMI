import 'package:bmi_app/widgets/age_weight_custom_widget.dart';
import 'package:bmi_app/widgets/bottom_navigation_bar.dart';
import 'package:bmi_app/widgets/custom_app_bar.dart';
import 'package:bmi_app/widgets/gender_custom_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  double height = 60;
  int age = 20;
  int weight = 60;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C2135),
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          //spacing:25,
          children: [
            Expanded(
              child: Row(
                //spacing:10,
                children: [
                  GenderCustomWidget(
                    pathImage: 'assets/icons/male.png',
                    title: 'Male',
                    isSelected: isMale,
                    onTap: () {
                      isMale = true;
                      setState(() {});
                    },
                  ),
                  GenderCustomWidget(
                    pathImage: 'assets/icons/female.png',
                    title: 'Female',
                    isSelected: !isMale,
                    onTap: () {
                      isMale = false;
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xff333244),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Height',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w300,
                        color: Color(0xff8B8C9E),
                      ),
                    ),
                    SizedBox(
                      height: 6,
                    ),
                    Text.rich(
                      TextSpan(
                          text: height.round().toString(),
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Color(0xffFFFFFF),
                          ),
                          children: [
                            TextSpan(
                              text: ' cm',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Color(0xffFFFFFF),
                              ),
                            )
                          ]),
                    ),
                    SizedBox(height: 20),
                    Slider(
                      activeColor: Color(0xffE83D67),
                      inactiveColor: Color(0xffFFFFFF),
                      value: height,
                      onChanged: (value) {
                        this.height = value;
                        setState(() {});
                      },
                      min: 20,
                      max: 200,
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Row(
                //spacing:10,
                children: [
                  Expanded(
                    child: AgeWeightCustomWidget(
                      heroTag1: "but1",
                      heroTag2: "but2",
                      title: 'Weight',
                      value: weight,
                      addOnPressed: () {
                        if (weight <= 250) {
                          weight++;
                          setState(() {});
                        }
                      },
                      removeOnPressed: () {
                        if (weight > 3) {
                          weight--;
                          setState(() {});
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: AgeWeightCustomWidget(
                      heroTag1: "but3",
                      heroTag2: "but4",
                      title: 'Age',
                      value: age,
                      addOnPressed: () {
                        if (age < 100) {
                          age++;
                          setState(() {});
                        }
                      },
                      removeOnPressed: () {
                        if (age > 0) {
                          age--;
                          setState(() {});
                        }
                      },
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBarWidget(),
    );
  }
}
