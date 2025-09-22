import 'package:flutter/material.dart';
import 'package:untitled/core/components/custom_button.dart';
import 'package:untitled/core/responsive/inject_responsive_info.dart';
import 'package:untitled/core/themes/colors.dart';
import 'package:untitled/features/auth/sign_in.dart';
import 'package:untitled/features/auth/sign_up_screen.dart';


class WelcomeScreen extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
        
        return Scaffold(
          backgroundColor: AppColors.bink,
            body: SingleChildScrollView(
              
              child: Padding(
                padding:  EdgeInsets.only(top:70.h,left: 30.w,right: 30.w),
                child: Column(
                  
                  children: [
                    SizedBox(height: 60.h,),
                    Center(
                      child: Text("Gleam Store",
                           style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                            color: AppColors.white,
                                      
                           ),
                          ),
                    ),
                     SizedBox(height: 60.h,),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         
                       Container(
                             width: 170.w,
                             height: 300.h,
                             child: ClipRRect(
                              borderRadius: BorderRadius.all(Radius.circular(20)),
                              child: Image.asset("assets/images/skincare.jpeg", fit: BoxFit.cover,)),
                         
                         ),

                      
                       ],
                     ),
                     SizedBox(height: 70.h,),
                    
                          CustomButton(
                            title:"Sign Up", titleColor: AppColors.bink, onPressed: () {
                              Navigator.push(
                                 context,
                                 MaterialPageRoute(builder: (context) => SignUpScreen()),
                                 ); },),
                          SizedBox(height: 30.h,),
                          CustomButton(
                            title:"Sign In", titleColor: AppColors.bink, onPressed: () { 
                                Navigator.push(
                                 context,
                                 MaterialPageRoute(builder: (context) => SignInScreen()),
                                 );
                             },),
                     

                  ],
                ),
              ),
            ),
        );
  }
  
}