import 'package:flutter/material.dart';
import 'package:untitled/core/components/custom_button.dart';
import 'package:untitled/core/components/custom_text_field.dart';
import 'package:untitled/core/components/validation.dart';
import 'package:untitled/core/responsive/inject_responsive_info.dart';
import 'package:untitled/core/themes/colors.dart';

import 'package:untitled/features/products/products_screen.dart';

class SignInScreen extends StatelessWidget
{
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
       
       return Scaffold(
         backgroundColor:AppColors.bink,
           appBar: AppBar(
            backgroundColor: AppColors.bink,
           ),
            body:
             SingleChildScrollView(
              child: Center(
                child: Container(
                  margin: EdgeInsets.only(left:  9.w,right:  9.w,top: 200.h),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12)
                  ),
                 
                  child: Form(
                    key: _formKey,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 30.h,),
                          Center(child: Text("Welcome Back",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w900,color: AppColors.bink))) ,
                          SizedBox(height: 30.h,),
                          Text("Email "),
                          SizedBox(height: 5.h,),
                          CustomTextFormField(
                            hintText: "Enter your email",
                            controller: emailController,
                            validator:(value)=>MyValidator().email_validator(value)),
                          SizedBox( height:  10.h),
                          Text("Password"),
                          SizedBox(height: 5.h,),
                          CustomTextFormField(
                            hintText: "Enter your password",
                            controller: passController,
                            validator:(value)=>MyValidator().pass_validator(value)),

                          SizedBox( height:  30.h),
                        CustomButton(
                            title: "Sign In",
                            titleColor: AppColors.white,
                            buttonColor: AppColors.bink,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                  showDialog(
                                  context: context,
                                   builder: (context) => AlertDialog(
                                   shape: RoundedRectangleBorder(
                                   borderRadius: BorderRadius.circular(20),
                                    ),
                               contentPadding: EdgeInsets.all(24),
                               title: Row(
                                children: [
                                 Icon(Icons.check_circle,
                                 color: AppColors.bink,), 
                                 SizedBox(width: 12),
                                 Expanded(
                                       child: Text(
                                            "Login Successful ",
                                               style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 22,
                                               color: AppColors.bink,
                                      ),
                                        ),
                                          ),
                                             ],
                                               ),
                                        content: Text(
                                           "You have successfully signed in.",
                                             style: TextStyle(fontSize: 18),
                                             ),
                                        ),
                                              );
                               Future.delayed(Duration(milliseconds: 1500), () {
                                 Navigator.pop(context);
                                 Navigator.push(
                                context,
                              MaterialPageRoute(builder: (context) => ProductsScreen()),
                             );
                           });
                          } else {
                          print("Please fix the errors before proceeding");
                        }
  },
),

                          SizedBox(height: 20.h,),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
       );
  }
  
}