import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_styles.dart';

class CounterCard extends StatelessWidget {
  final String label;
  final int value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const CounterCard(
    {super.key, 
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.v24263B,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: AppStyles.labelStyle),
          Text(value.toString(), style: AppStyles.numberStyle),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RawMaterialButton(
                onPressed: onMinus,
                elevation: 0,
                constraints: BoxConstraints.tightFor(width: 48, height: 48),
                shape: CircleBorder(),
                fillColor: AppColors.f8B8C9E,
                child: Icon(Icons.remove, color: AppColors.bMICalculator),
              ),
              SizedBox(width: 15),
              RawMaterialButton(
                onPressed: onPlus,
                elevation: 0,
                constraints: BoxConstraints.tightFor(width: 48, height: 48),
                shape: CircleBorder(),
                fillColor: AppColors.f8B8C9E,
                child: Icon(Icons.add, color: AppColors.bMICalculator),
              ),
            ],
          ),
        ],
      ),
    );
  }
}