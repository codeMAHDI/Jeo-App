import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jeo_app/core/app_routes/app_routes.dart';
import 'package:jeo_app/utils/app_colors/app_colors.dart';
import 'package:jeo_app/utils/app_const/app_const.dart';
import 'package:jeo_app/utils/app_icons/app_icons.dart';
import 'package:jeo_app/view/components/custom_button/custom_button.dart';
import 'package:jeo_app/view/components/custom_image/custom_image.dart';
import 'package:jeo_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:jeo_app/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:jeo_app/view/components/custom_text/custom_text.dart';

import '../../components/custom_nav_bar/navbar.dart';

class NetworkScreen extends StatelessWidget {
  const NetworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(leftIcon: false, titleName: "Join Network"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                  color: AppColors.primary2,
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CustomNetworkImage(
                          imageUrl: AppConstants.girlsPhoto,
                          height: 80,
                          width: 80,
                          boxShape: BoxShape.circle,
                          border: Border.all(color: AppColors.primary3, width: 2),
                        ),
                        CustomText(
                          text: "Tech Innovators",
                          fontSize: 20,
                          left: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    CustomText(
                      top: 10,
                      text:
                          "A community for tech enthusiasts, entrepreneurs, and developers sharing insights and opportunities.",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      maxLines: 3,
                      color: AppColors.textClr2,
                      textAlign: TextAlign.start,
                      bottom: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: CustomText(
                            text: "2,847 Members",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primary3,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: CustomText(
                            text: "Private network",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                            flex: 5,
                            child: CustomButton(onTap: (){
                              Get.toNamed(AppRoutes.createNetworkScreen);
                            },title: "Join Network",)),
                        Flexible(
                            flex: 1,
                            child: CustomImage(imageSrc: AppIcons.sharebutton))
                      ],
                    ),
                    ///=========List Post =========

                  ],
                ),
              ),
              SizedBox(height: 20,),
              Container(
                // padding: EdgeInsets.only(left: 16, top: 16, bottom: 16,right: 16),
                decoration: BoxDecoration(
                  color: AppColors.primary2,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Color(0xff374151), width: 1),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10, top: 10, bottom: 10,),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CustomNetworkImage(
                                imageUrl: AppConstants.girlsPhoto,
                                height: 44,
                                width: 44,
                                boxShape: BoxShape.circle,
                              ),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: "Keisha Johnson",
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.white,
                                  ),
                                  CustomText(
                                    text: "CEO, TechStart • 2h ago",
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textClr2,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    CustomText(
                      top: 10,
                      left: 10,
                      right: 10,
                      text:
                      "Just closed our Series A funding! 🚀 Thank you to all the amazing investors who believed in our vision. Black excellence in tech! #BlackWallStreet #TechEntrepreneur",
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      maxLines: 10,
                      textAlign: TextAlign.start,
                      bottom: 10,
                    ),
                    CustomNetworkImage(
                      imageUrl: AppConstants.nearbyVenuesImage,
                      height: 300,
                      width: MediaQuery.sizeOf(context).width,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.favorite,color: AppColors.textClr2,size: 20,),
                                  CustomText(text: "234",fontSize: 14,left: 6,fontWeight: FontWeight.w400,color: AppColors.textClr2,)
                                ],
                              ),
                              SizedBox(width: 16,),
                              Row(
                                children: [
                                  Icon(Icons.chat_rounded,color: AppColors.textClr2,size: 20,),
                                  CustomText(text: "234",fontSize: 14,left: 6, fontWeight: FontWeight.w400,color: AppColors.textClr2,)
                                ],
                              ),
                            ],
                          ),
                          IconButton(onPressed: (){}, icon: CustomImage(imageSrc: AppIcons.share))
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Divider(
                        color: AppColors.textClr2,
                        thickness: .2,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Row(
                                children: [
                                  Icon(Icons.favorite_border,color: AppColors.textClr2,size: 20,),
                                  SizedBox(width: 10),
                                  CustomText(
                                    text: "Like",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textClr2,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Row(
                                children: [
                                  Icon(Icons.chat_bubble_outline,color: AppColors.textClr2,size: 20,),
                                  SizedBox(width: 10),
                                  CustomText(
                                    text: "Comment",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textClr2,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Row(
                                children: [
                                  CustomImage(
                                    imageSrc: AppIcons.share,
                                  ),
                                  SizedBox(width: 10),
                                  CustomText(
                                    text: "Share",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textClr2,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Navbar(currentIndex: 1),
    );
  }
}
