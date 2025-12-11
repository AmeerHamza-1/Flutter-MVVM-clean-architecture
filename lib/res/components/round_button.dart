import 'package:flutter/material.dart';
import 'package:proj_using_mvvm/res/color.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final VoidCallback onPress;
  final bool loading;
  const RoundButton({super.key,
  required this.title,
  required this.onPress,
  this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.blueColor,
          borderRadius: BorderRadius.circular(10),
        
        ),
        child: Center(
          child: loading? const CircularProgressIndicator(
            color: AppColors.whiteColor,
          ): Text(
            title,
            style: const TextStyle(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
