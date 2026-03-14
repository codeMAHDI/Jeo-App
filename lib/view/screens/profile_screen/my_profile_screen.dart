import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jeo_app/core/app_routes/app_routes.dart';
import 'package:jeo_app/utils/app_colors/app_colors.dart';
import 'package:jeo_app/utils/app_const/app_const.dart';
import 'package:jeo_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:jeo_app/view/components/custom_text/custom_text.dart';
import 'package:jeo_app/view/screens/profile_screen/controller/profile_controller.dart';
import '../../../utils/app_icons/app_icons.dart';
import '../../components/custom_image/custom_image.dart';
import '../../components/custom_royel_appbar/custom_royel_appbar.dart';

class MyProfileScreen extends StatefulWidget {
  MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  final profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(leftIcon: true, titleName: "My Profile"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: CustomNetworkImage(
                imageUrl: AppConstants.girlsPhoto,
                height: 100,
                width: 100,
                boxShape: BoxShape.circle,
                border: Border.all(color: AppColors.primary3, width: 2),
              ),
            ),
            CustomText(
              top: 8,
              text: "Justina Jonhon",
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
            CustomText(
              top: 2,
              text: "@sophia.anderson",
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textClr2,
            ),
            CustomText(
              top: 12,
              text:
                  "Creative designer & digital artist. Passionate about minimalism and modern aesthetics.",
              fontSize: 14,
              fontWeight: FontWeight.w400,
              maxLines: 2,
              color: AppColors.textClr2,
              bottom: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    CustomText(
                      top: 2,
                      text: "2.4k",
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                    CustomText(
                      top: 2,
                      text: "Posts",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textClr2,
                    ),
                  ],
                ),
                Container(height: 40, width: 1, color: AppColors.textClr2),
                Column(
                  children: [
                    CustomText(
                      top: 2,
                      text: "18.5k",
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                    CustomText(
                      top: 2,
                      text: "Friends",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textClr2,
                    ),
                  ],
                ),
                Container(height: 40, width: 1, color: AppColors.textClr2),
                Column(
                  children: [
                    CustomText(
                      top: 2,
                      text: "842",
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                    CustomText(
                      top: 2,
                      text: "Following",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textClr2,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: GestureDetector(
                onTap: (){
                  Get.toNamed(AppRoutes.myListingsScreen);
                },
                child: Container(
                  width: MediaQuery.sizeOf(context).width,
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(color: AppColors.primary3,width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.menu,size: 20,color: AppColors.white,),
                      CustomText(text: "My Listings",fontSize: 16,fontWeight: FontWeight.w500,left: 10,),
                    ],
                  ),
                ),
              ),
            ),
            /*      Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: CustomTabBar(
                tabs: profileController.nameList,
                selectedIndex: profileController.currentIndex.value,
                onTabSelected: (value) {
                  profileController.currentIndex.value = value;
                  setState(() {});
                },
                selectedColor: AppColors.primary3,
                unselectedColor: AppColors.textClr2,
              ),
            ),*/
            SizedBox(height: 20),

            if (profileController.currentIndex.value == 0)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  // padding: EdgeInsets.only(left: 16, top: 16, bottom: 16,right: 16),
                  decoration: BoxDecoration(
                    color: AppColors.primary2,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xff374151), width: 1),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 10,
                          top: 10,
                          bottom: 10,
                        ),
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
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.more_vert,
                                color: AppColors.textClr2,
                              ),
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
                                    Icon(
                                      Icons.favorite,
                                      color: AppColors.textClr2,
                                      size: 20,
                                    ),
                                    CustomText(
                                      text: "234",
                                      fontSize: 14,
                                      left: 6,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.textClr2,
                                    ),
                                  ],
                                ),
                                SizedBox(width: 16),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.chat_rounded,
                                      color: AppColors.textClr2,
                                      size: 20,
                                    ),
                                    CustomText(
                                      text: "234",
                                      fontSize: 14,
                                      left: 6,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.textClr2,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: CustomImage(imageSrc: AppIcons.share),
                            ),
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
                                    Icon(
                                      Icons.favorite_border,
                                      color: AppColors.textClr2,
                                      size: 20,
                                    ),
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
                                    Icon(
                                      Icons.chat_bubble_outline,
                                      color: AppColors.textClr2,
                                      size: 20,
                                    ),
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
                                    CustomImage(imageSrc: AppIcons.share),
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
              ),
          ],
        ),
      ),
    );
  }
}
