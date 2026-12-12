import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_styles.dart';

class BottomButton extends StatelessWidget {
  final String buttonTitle;
  final VoidCallback onTap;

  const BottomButton(
    {super.key, 
    required this.buttonTitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: AppColors.e83D67,
        margin: EdgeInsets.only(top: 10),
        width: double.infinity,
        height: 75,
        child: Center(
          child: Text(buttonTitle, style: AppStyles.largeButtonStyle),
        ),
      ),
    );
  }
}