import 'package:flutter/material.dart';
import 'package:jeo_app/utils/app_colors/app_colors.dart';
import 'package:jeo_app/utils/app_const/app_const.dart';
import 'package:jeo_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:jeo_app/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:jeo_app/view/components/custom_text/custom_text.dart';

class MyListingsScreen extends StatelessWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(leftIcon: true, titleName: "My Listings"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.primary2,borderRadius: BorderRadius.circular(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomNetworkImage(
                        imageUrl: AppConstants.girlsPhoto,
                        height: 80,
                        width: 80,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            left: 16,
                            text: "Wireless Noise-\nCanceling Headphones",
                            fontSize: 16,
                            maxLines: 2,
                            textAlign: TextAlign.start,
                            fontWeight: FontWeight.w600,
                          ),
                          CustomText(
                            top: 6,
                            left: 16,
                            text: "\$249.99",
                            fontSize: 18,
                            textAlign: TextAlign.start,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary3,
                            bottom: 8,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0),
                            child: Container(
                              width: 120,
                              height: 35,
                              decoration: BoxDecoration(
                                color: AppColors.primary3,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: CustomText(
                                  text: "Electronics",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      flex: 2,
                        child: Container(
                          padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(color: AppColors.primary3,width: 1),
                      ),
                      child: Center(child: CustomText(text: "Edit",fontWeight: FontWeight.w500,fontSize: 16,color: AppColors.primary3,)),
                    )
                    ),
                    SizedBox(width: 4,),
                    Flexible(
                        flex: 2,
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: AppColors.primary3,width: 1),
                          ),
                          child: Center(child: CustomText(text: "Deactivate",fontWeight: FontWeight.w500,fontSize: 16,color: AppColors.primary3)),
                        )
                    ),
                    SizedBox(width: 4,),
                    Flexible(
                        flex: 2,
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: AppColors.primary3,width: 1),
                          ),
                          child: Center(child: CustomText(text: "Delete",fontWeight: FontWeight.w500,fontSize: 16,color: AppColors.primary3)),
                        )
                    ),
                  ],
                )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
