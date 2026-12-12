import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/gender_card.dart';
import '../widgets/height_card.dart';
import '../widgets/counter_card.dart';
import '../widgets/bottom_button.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  int height = 150;
  int weight = 60;
  int age = 26;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BMI Calculator'),
        centerTitle: true,
        backgroundColor: AppColors.v24263B,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GenderCard(
                    icon: Icons.male,
                    label: 'Male',
                    color: isMale ? AppColors.v24263B : AppColors.n333244,
                    onTap: () {
                      setState(() {
                        isMale = true;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: GenderCard(
                    icon: Icons.female,
                    label: 'Female',
                    color: !isMale ? AppColors.v24263B : AppColors.n333244,
                    onTap: () {
                      setState(() {
                        isMale = false;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: HeightCard(
              height: height,
              onChanged: (double newValue) {
                setState(() {
                  height = newValue.round();
                });
              },
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: CounterCard(
                    label: 'Weight',
                    value: weight,
                    onMinus: () {
                      setState(() {
                        if (weight > 1) weight--;
                      });
                    },
                    onPlus: () {
                      setState(() {
                        weight++;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: CounterCard(
                    label: 'Age',
                    value: age,
                    onMinus: () {
                      setState(() {
                        if (age > 1) age--;
                      });
                    },
                    onPlus: () {
                      setState(() {
                        age++;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          BottomButton(
            buttonTitle: 'Calculate',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}