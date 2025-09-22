
import 'package:flutter/material.dart';
import 'package:untitled/core/responsive/inject_responsive_info.dart';
import 'package:untitled/core/themes/colors.dart';


class CustomButton extends StatelessWidget
{
  final String title;
  final Color titleColor;
  final Color buttonColor;
  final  Function()? onPressed;
  const CustomButton({super.key, required this.title, required this.titleColor, this.buttonColor=AppColors.white,required this.onPressed});

  @override
  Widget build(BuildContext context) {
          return SizedBox(
            
            width:double.infinity,
            height: 80.h,
            
            child:  ElevatedButton(
                           onPressed: onPressed,
                            style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColor,
                            shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20), 
                          ),
                         ),
                          child:                
                          Text(title,
                          style: TextStyle(color:titleColor,fontSize: 20,fontWeight: FontWeight.w700),)),
          );
  }
  
}