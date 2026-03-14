import 'package:flutter/material.dart';
import 'package:jeo_app/utils/app_const/app_const.dart';
import 'package:jeo_app/utils/app_icons/app_icons.dart';
import 'package:jeo_app/view/components/custom_image/custom_image.dart';
import 'package:jeo_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:jeo_app/view/components/custom_text_field/custom_text_field.dart';
import '../../../utils/app_colors/app_colors.dart';
import '../../components/custom_text/custom_text.dart';

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 70),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BackButton(color: AppColors.white),
                CustomText(
                  text: "Create Post",
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: CustomText(
                      text: "Post",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            Divider(color: AppColors.textClr2, thickness: .2),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
              children: [
                Row(
                  children: [
                    CustomNetworkImage(
                      imageUrl: AppConstants.girlsPhoto,
                      height: 50,
                      width: 50,
                      boxShape: BoxShape.circle,
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        CustomText(
                          text: "Maya Mariya",
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          bottom: 8,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary2,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Row(
                            children: [
                              CustomImage(
                                imageSrc: AppIcons.worldIcon,
                                imageColor: Color(0xffE1E6EF),
                              ),
                              CustomText(
                                left: 6,
                                text: "Public",
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color(0xffE1E6EF),
                              ),
                              Icon(Icons.keyboard_arrow_down,color: Color(0xffE1E6EF))
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16,),
                CustomTextField(
                  hintText: "What's on your mind ?",
                  maxLines: 6,
                  fillColor: Color(0xff1F2937),
                  fieldBorderColor: Color(0xff374151),
                ),
                SizedBox(height: 20,),
                Container(
                  padding: EdgeInsets.all(10),
                  width: MediaQuery.sizeOf(context).width,
                  decoration: BoxDecoration(
                    color: AppColors.primary2,
                    borderRadius: BorderRadius.circular(13)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CustomImage(imageSrc: AppIcons.aiIcon),
                          SizedBox(width: 10,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(text: "Write with AI",fontSize: 16,fontWeight: FontWeight.w500,),
                              CustomText(text: "Get help writing your post",fontSize: 14,fontWeight: FontWeight.w400,color: AppColors.textClr2,),
                            ],
                          ),
                        ],
                      ),
                      Icon(Icons.arrow_forward,size: 26,color: AppColors.textClr2,)
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                Container(
                  padding: EdgeInsets.all(12),
                  width: MediaQuery.sizeOf(context).width,
                  decoration: BoxDecoration(
                      color: AppColors.primary2,
                      borderRadius: BorderRadius.circular(13)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CustomImage(imageSrc: AppIcons.videosIcon),
                          SizedBox(width: 10,),
                          CustomText(text: "Live video",fontSize: 16,fontWeight: FontWeight.w500,)
                        ],
                      ),
                      Icon(Icons.arrow_forward_ios,size: 20,color: AppColors.textClr2,)
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                CustomText(text: "Add to your post",fontSize: 16,fontWeight: FontWeight.w600,textAlign: TextAlign.start,),
                SizedBox(height: 20,),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Container(
                     padding: EdgeInsets.all(16),
                     width: MediaQuery.sizeOf(context).width/2.3,
                     decoration: BoxDecoration(
                         color: AppColors.primary2,
                         borderRadius: BorderRadius.circular(13)
                     ),
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.start,
                       children: [
                         CustomImage(imageSrc: AppIcons.cirkelImage),
                         SizedBox(width: 10,),
                         CustomText(text: "Photo",fontSize: 16,fontWeight: FontWeight.w500,),

                       ],
                     ),
                   ),
                   Container(
                     padding: EdgeInsets.all(16),
                     width: MediaQuery.sizeOf(context).width/2.3,
                     decoration: BoxDecoration(
                         color: AppColors.primary2,
                         borderRadius: BorderRadius.circular(13)
                     ),
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.start,
                       children: [
                         CustomImage(imageSrc: AppIcons.cirkelvideo),
                         SizedBox(width: 10,),
                         CustomText(text: "Video",fontSize: 16,fontWeight: FontWeight.w500,),

                       ],
                     ),
                   ),
                 ],
               ),
                SizedBox(height: 8,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      width: MediaQuery.sizeOf(context).width/2.3,
                      decoration: BoxDecoration(
                          color: AppColors.primary2,
                          borderRadius: BorderRadius.circular(13)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomImage(imageSrc: AppIcons.cirkelGib),
                          SizedBox(width: 10,),
                          CustomText(text: "GIF",fontSize: 16,fontWeight: FontWeight.w500,),

                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(16),
                      width: MediaQuery.sizeOf(context).width/2.3,
                      decoration: BoxDecoration(
                          color: AppColors.primary2,
                          borderRadius: BorderRadius.circular(13)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomImage(imageSrc: AppIcons.cirkellocation),
                          SizedBox(width: 10,),
                          CustomText(text: "Location",fontSize: 16,fontWeight: FontWeight.w500,),

                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      width: MediaQuery.sizeOf(context).width/2.3,
                      decoration: BoxDecoration(
                          color: AppColors.primary2,
                          borderRadius: BorderRadius.circular(13)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomImage(imageSrc: AppIcons.tagIcon),
                          SizedBox(width: 10,),
                          CustomText(text: "Tag People",fontSize: 16,fontWeight: FontWeight.w500,),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(16),
                      width: MediaQuery.sizeOf(context).width/2.3,
                      decoration: BoxDecoration(
                          color: AppColors.primary2,
                          borderRadius: BorderRadius.circular(13)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomImage(imageSrc: AppIcons.sheduleIcons),
                          SizedBox(width: 10,),
                          CustomText(text: "Schedule",fontSize: 16,fontWeight: FontWeight.w500,),
                        ],
                      ),
                    ),
                  ],
                ),


              ],
            ),
          )
          ],
        ),
      ),
    );
  }
}
