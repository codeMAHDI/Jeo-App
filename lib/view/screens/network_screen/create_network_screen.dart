import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:jeo_app/view/components/custom_button/custom_button.dart';
import 'package:jeo_app/view/components/custom_button/custom_button_two.dart';
import 'package:jeo_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:jeo_app/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:jeo_app/view/components/custom_text/custom_text.dart';

import '../../../utils/app_colors/app_colors.dart';
import '../../../utils/app_const/app_const.dart';
import '../../components/custom_netwrok_image/custom_network_image.dart';
import '../profile_screen/controller/profile_controller.dart';

class CreateNetworkScreen extends StatelessWidget {
  CreateNetworkScreen({super.key});
  final userProfileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(leftIcon: true, titleName: "Create Network"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  children: [
                    Obx(() {
                      if (userProfileController.selectedImage.value != null) {
                        return Container(
                          height: 100.h,
                          width: 100.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primary3,
                              width: 2,
                            ),
                            image: DecorationImage(
                              image: FileImage(
                                userProfileController.selectedImage.value!,
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      } else {
                        return CustomNetworkImage(
                          imageUrl: AppConstants.profileImage,
                          height: 100.h,
                          width: 100.w,
                          border: Border.all(color: AppColors.primary3, width: 2),
                          boxShape: BoxShape.circle,
                        );
                      }
                    }),
                    Positioned(
                      bottom: 5,
                      right: 0,
                      child: GestureDetector(
                        onTap: () {
                          userProfileController.pickImageFromGallery();
                        },
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              CustomFormCard(
                title: "Network Name",
                hintText: "Enter group name",
                controller: TextEditingController(),
              ),
              CustomFormCard(
                title: "Description",
                hintText: "What’s your group about?",
                maxLine: 3,
                controller: TextEditingController(),
              ),
              CustomText(
                text: "Group Type",
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.start,
                fontSize: 16,
                bottom: 10,
              ),
              Container(
                padding: EdgeInsets.all(10),
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                  color: AppColors.primary2,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: AppColors.primary4)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: "Public Group",
                          fontWeight: FontWeight.w500,
                          textAlign: TextAlign.start,
                          fontSize: 16,
                        ),
                        CustomText(
                          text: "Anyone can join",
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          color: AppColors.textClr2,
                        ),
                      ],
                    ),
                    Switch(value: true, onChanged: (value){})
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.all(10),
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                    color: AppColors.primary2,
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(color: AppColors.primary4)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: "Private Group",
                          fontWeight: FontWeight.w500,
                          textAlign: TextAlign.start,
                          fontSize: 16,
                        ),
                        CustomText(
                          text: "Admin approval required",
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          color: AppColors.textClr2,
                        ),
                      ],
                    ),
                    Switch(value: false, onChanged: (value){})
                  ],
                ),
              ),
              SizedBox(height: 10,),
              CustomFormCard(
                title: "Invite Members",
                hintText: "Current Password",
                controller: TextEditingController(),
              ),
              CustomFormCard(
                title: "Email",
                hintText: "enter email",
                controller: TextEditingController(),
              ),
              SizedBox(height: 20,),
              CustomButton(onTap: (){},title: "Create Group",),
              SizedBox(height: 16,),
              CustomButtonTwo(onTap: (){},title: "Cancel",fillColor: AppColors.primary2,),
              SizedBox(height: 50,),
            ],
          ),
        ),
      ),
    );
  }
}
