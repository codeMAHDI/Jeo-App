import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:jeo_app/view/components/custom_pin_code/custom_pin_code.dart';
import '../../../../core/app_routes/app_routes.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../../utils/app_icons/app_icons.dart';
import '../../../components/custom_button/custom_button.dart';
import '../../../components/custom_image/custom_image.dart';
import '../../../components/custom_text/custom_text.dart';

class VerifyOtpScreen extends StatelessWidget {
  const VerifyOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 20,
            right: 20,
            top: 80,
            bottom: 20,
          ),
          child: Center(
            child: Column(
              children: [
                Center(child: CustomImage(imageSrc: AppIcons.logo,height: 100,width: 100,)),
                SizedBox(height: 40),
                Container(
                  width: MediaQuery.of(context).size.width,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: AppColors.primary2
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: "VERIFY OTP",
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                          bottom: 20,
                        ),    CustomText(
                          text: "Enter the 4-digit code sent to your email or phone number.",
                          fontSize: 14,
                          maxLines: 2,
                          fontWeight: FontWeight.w400,
                          color: AppColors.white,
                          bottom: 20,
                        ),
                        CustomPinCode(controller: TextEditingController()),
                        SizedBox(height: 20,),
                        CustomButton(
                          onTap: () {
                            Get.toNamed(AppRoutes.forgotPassScreen);
                          },
                          title: "VERIFY",
                          borderRadius: 30,
                        ),
                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(text: "Didn't receive the code? ", fontSize: 14,fontWeight: FontWeight.w400,),
                            TextButton(
                              onPressed: () {
                                //Get.toNamed(AppRoutes.registrationScreen);
                              },
                              child: CustomText(text: "Resend", fontSize: 14,fontWeight: FontWeight.w400,color: AppColors.primary3,),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        TextButton(
                          onPressed: () {
                            Get.toNamed(AppRoutes.loginScreen);
                          },
                          child: CustomText(text: "Back to Log In", fontSize: 14,fontWeight: FontWeight.w400,color: AppColors.primary3,),
                        ),

                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
