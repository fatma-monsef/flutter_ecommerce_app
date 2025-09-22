import 'package:flutter/material.dart';
import 'package:untitled/core/components/custom_button.dart';
import 'package:untitled/core/components/custom_text_field.dart';
import 'package:untitled/core/components/validation.dart';
import 'package:untitled/core/responsive/inject_responsive_info.dart';
import 'package:untitled/core/themes/colors.dart';
import 'package:untitled/features/products/products_screen.dart';

class SignUpScreen extends StatelessWidget
{
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmPassController = TextEditingController();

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
                  margin: EdgeInsets.symmetric(vertical:70.h,horizontal:  9.w),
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
                          Center(child: Text("Create Account",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w900,color: AppColors.bink))) ,
                          SizedBox(height: 30.h,),
                          Text("Full Name "),
                          SizedBox(height: 5.h,),
                          CustomTextFormField(
                            hintText: "Enter your full name",
                            controller: nameController,
                            validator:(value)=>MyValidator().full_name_validator(value)),
                          SizedBox( height:  10.h),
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
                          
                          SizedBox( height:  10.h),
                          Text("Confirm Password"),
                          SizedBox(height: 5.h,),
                          CustomTextFormField(
                            hintText: "Confirm your password",
                            controller: confirmPassController,
                            validator:(value)=>MyValidator().confirm_validator(value,passController.text)),
                          SizedBox( height:  30.h),
                         CustomButton(
                              title: "Create Account",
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
                                         Icon(
                                             Icons.check_circle,
                                             color: AppColors.bink,
                                              size: 40, 
                                           ),
                                       SizedBox(width: 12),
                                       Expanded(
                                         child: Text(
                                           "Account Created ",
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
                                        "Your account has been created successfully.",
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