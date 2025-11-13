import 'package:flutter/material.dart';

class AgeWeightCustomWidget extends StatelessWidget {
  const AgeWeightCustomWidget(
      {super.key,
        required this.title,
        required this.value,
        this.addOnPressed,
        this.removeOnPressed, required this.heroTag1, required this.heroTag2});
  final String title;
  final int value;
  final void Function()? addOnPressed;
  final void Function()? removeOnPressed;
  final String heroTag1;
  final String heroTag2;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xff24263D),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w300,
                color: Color(0xff8D8C9E)),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            value.toString(),
            style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Color(0xffFFFFFF)),
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              FloatingActionButton(
                heroTag: heroTag1,
                backgroundColor: Color(0xff888C9E),
                elevation: 10,
                shape: CircleBorder(),
                onPressed: addOnPressed,
                child: Icon(
                  Icons.add,
                  color: Color(0xffFFFFFF),
                ),
              ),
              FloatingActionButton(
                heroTag: heroTag2,
                backgroundColor: Color(0xff888C9E),
                elevation: 10,
                shape: CircleBorder(),
                onPressed: removeOnPressed,
                child: Icon(
                  Icons.remove,
                  color: Color(0xffFFFFFF),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}