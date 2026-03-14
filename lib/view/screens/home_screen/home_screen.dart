import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeo_app/utils/app_colors/app_colors.dart';
import 'package:jeo_app/utils/app_const/app_const.dart';
import 'package:jeo_app/utils/app_icons/app_icons.dart';
import 'package:jeo_app/view/components/custom_image/custom_image.dart';
import 'package:jeo_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:jeo_app/view/components/custom_text/custom_text.dart';
import 'package:jeo_app/view/components/custom_text_field/custom_text_field.dart';
import '../../../core/app_routes/app_routes.dart';
import '../../components/custom_nav_bar/navbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.only(left: 10, top: 70, bottom: 8,),
            width: MediaQuery.of(context).size.width,
            color: AppColors.primary2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  left: 10,
                  text: "BWS Jr.",
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary3,
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: CustomImage(imageSrc: AppIcons.searchIcon),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: CustomImage(imageSrc: AppIcons.cartonIcon),
                    ),
                    IconButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.notificationScreen);
                      },
                      icon: CustomImage(imageSrc: AppIcons.notificationIcon),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: EdgeInsets.only(top: 6, left: 16, right: 16),
              children: [
                ///============= Story =============
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      SizedBox(width: 8),
                      Column(
                        children: [
                          CustomImage(imageSrc: AppIcons.storyIcon),
                          CustomText(
                            text: "Your Story",
                            fontSize: 14,
                            top: 6,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textClr2,
                          ),
                        ],
                      ),
                      SizedBox(width: 6),
                      Row(
                        children: List.generate(6, (value) {
                          return Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Column(
                              children: [
                                CustomNetworkImage(
                                  imageUrl: AppConstants.girlsPhoto,
                                  height: 64,
                                  width: 64,
                                  boxShape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.primary3,
                                    width: 2,
                                  ),
                                ),
                                CustomText(
                                  text: "Maya",
                                  fontSize: 14,
                                  top: 6,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textClr2,
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                ///============= Create post =============
                Container(
                  padding: EdgeInsets.only(top: 16, left: 16, right: 16),
                  decoration: BoxDecoration(
                    color: AppColors.primary2,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xff374151), width: 1),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Flexible(
                            flex: 1,
                            child: CustomNetworkImage(
                              imageUrl: AppConstants.girlsPhoto,
                              height: 44,
                              width: 44,
                              boxShape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 10),
                          Flexible(
                            flex: 7,
                            child: CustomTextField(
                              readOnly: true,
                              onTap: (){
                                Get.toNamed(AppRoutes.createPostScreen);
                              },
                              hintStyle: TextStyle(color: Color(0xff9CA3AF)),
                              fillColor: Color(0xff374151),
                              hintText: "What's on your mind ?",
                              isDens: true,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Row(
                                  children: [
                                    CustomImage(imageSrc: AppIcons.imageIcon),
                                    SizedBox(width: 10),
                                    CustomText(
                                      text: "Photo",
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.textClr,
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
                                    CustomImage(imageSrc: AppIcons.videoIcon),
                                    SizedBox(width: 10),
                                    CustomText(
                                      text: "Video",
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.textClr,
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
                                      imageSrc: AppIcons.businessIcon,
                                    ),
                                    SizedBox(width: 10),
                                    CustomText(
                                      text: "Business",
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.textClr,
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
                SizedBox(height: 20),

                ///=========List Post =========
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
        ],
      ),
      bottomNavigationBar: Navbar(currentIndex: 0),
    );
  }
}
