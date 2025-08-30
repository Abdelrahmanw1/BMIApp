import 'package:flutter/material.dart';

import 'home_screen.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

double CalculateBmi(int height, int weight)
{
  double heightinmeters = height /100;
  return weight/(heightinmeters*heightinmeters);
}
class BmiResult {
  final double bmi;
  late String statusText;
  late String description;
  late Color statusColor;

  BmiResult(this.bmi) {
    _evaluateBmi();
  }

  void _evaluateBmi() {
    if (bmi < 18.5) {
      statusText = "Underweight";
      description = "You are underweight, try to eat more balanced meals.";
      statusColor = Colors.orange;
    } else if (bmi >= 18.5 && bmi < 25) {
      statusText = "Normal";
      description = "You have a Normal Body Weight, Good Job.";
      statusColor = Colors.green;
    } else if (bmi >= 25 && bmi < 30) {
      statusText = "Overweight";
      description = "You are overweight, try to exercise more.";
      statusColor = Colors.yellow;
    } else {
      statusText = "Obese";
      description = "You are obese, consider consulting a doctor.";
      statusColor = Colors.red;
    }
  }
}
class _ResultScreenState extends State<ResultScreen> {
  BmiResult result = BmiResult(CalculateBmi(height, weight));
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            automaticallyImplyLeading: false,
          title: Text("BMI Calculator"),
        ),
        body: Padding(
    padding: const EdgeInsets.symmetric(horizontal:26 ,vertical: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Your Result", style: TextStyle(
           color: Colors.white,
               fontWeight: FontWeight.bold,
          fontSize: 40

        ),),

        SizedBox(height: 30),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal:26 ,vertical: 20),
            child: Container(
              alignment: Alignment.center,
              width: 319,
            height: 503,
            decoration: BoxDecoration(
              color: Color(0xff333244)
            ),
              child: Column(

                children: [
                  SizedBox(height: 58),
                  Text(result.statusText, style: TextStyle(
                    color: result.statusColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                  ),),
                  SizedBox(height: 30),
                  Text(CalculateBmi(height, weight).toStringAsFixed(2),style: TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.bold
                  ),),
                  SizedBox(height: 60),
                  Text(result.description, style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.normal

                  ),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            ),
          ),
        )
      ],
    ),
    ),
      bottomNavigationBar: SafeArea(
        child: Material(
          color: Color(0xffE83D67),
          child: InkWell(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 100,
              alignment: Alignment.center,
              child: Text(
                "Re - Calculate",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontSize: 32,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}