import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../../../../core/app_routes/app_routes.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../../utils/app_icons/app_icons.dart';
import '../../../components/custom_button/custom_button.dart';
import '../../../components/custom_from_card/custom_from_card.dart';
import '../../../components/custom_image/custom_image.dart';
import '../../../components/custom_text/custom_text.dart';

class SetNewPassword extends StatelessWidget {
  const SetNewPassword({super.key});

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
                          text: "Set a new password",
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                          bottom: 20,
                        ),
                        SizedBox(height: 20,),
                        CustomFormCard(
                          title: "New Password",
                          hintText: "Enter your password",
                          titleColor: AppColors.white,
                          isPassword: true,
                          controller: TextEditingController(),
                        ), CustomFormCard(
                          title: "Confirm New Password",
                          hintText: "Enter your password",
                          isPassword: true,
                          titleColor: AppColors.white,
                          controller: TextEditingController(),
                        ),
                        SizedBox(height: 20,),
                        CustomButton(
                          onTap: () {
                            Get.toNamed(AppRoutes.loginScreen);
                          },
                          title: "UPDATE PASSWORD",
                          borderRadius: 30,
                        ),
                        SizedBox(height: 20,),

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
