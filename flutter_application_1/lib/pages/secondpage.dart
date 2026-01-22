import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String name;
  final String lastname;
  final String gender;
  final double weight;
  final double height;

  const SecondPage({
    super.key,
    required this.name,
    required this.lastname,
    required this.gender,
    required this.weight,
    required this.height,
  });

  double calculateBMI() {
    final heightM = height / 100;
    return weight / (heightM * heightM);
  }

  double calculateBMR() {
    if (gender == 'male') {
      return (10 * weight) + (6.25 * height) - (5 * 25) + 5;
    } else {
      return (10 * weight) + (6.25 * height) - (5 * 25) - 161;
    }
  }

  String bmiResult(double bmi) {
    if (bmi < 18.5) return 'ผอม';
    if (bmi < 23) return 'ปกติ';
    if (bmi < 25) return 'น้ำหนักเกิน';
    if (bmi < 30) return 'อ้วน';
    return 'อ้วนมาก';
  }

  @override
  Widget build(BuildContext context) {
    final bmi = calculateBMI();
    final bmr = calculateBMR();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Result"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('$name $lastname',
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text('เพศ: ${gender == 'male' ? 'ชาย' : 'หญิง'}'),
                Text('น้ำหนัก: $weight กก.'),
                Text('ส่วนสูง: $height ซม.'),
                const Divider(height: 30),
                Text('BMI: ${bmi.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 18)),
                Text('ผล BMI: ${bmiResult(bmi)}'),
                const SizedBox(height: 10),
                Text('BMR: ${bmr.toStringAsFixed(0)} kcal/วัน',
                    style: const TextStyle(fontSize: 18)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
