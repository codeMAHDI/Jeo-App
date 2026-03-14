import 'package:flutter/material.dart';
import 'package:jeo_app/utils/app_colors/app_colors.dart';
import 'package:jeo_app/utils/app_const/app_const.dart';
import 'package:jeo_app/view/components/custom_button/custom_button.dart';
import 'package:jeo_app/view/components/custom_button/custom_button_two.dart';
import 'package:jeo_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:jeo_app/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:jeo_app/view/components/custom_text/custom_text.dart';

class FeaturedDetailsScreen extends StatelessWidget {
  const FeaturedDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(leftIcon: true, titleName: "Product Details"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomNetworkImage(
              imageUrl: AppConstants.allSportsImage,
              height: 300,
              width: MediaQuery.sizeOf(context).width,
            ),
            CustomText(
              text: "Vintage Leather Handbag",
              fontSize: 18,
              fontWeight: FontWeight.w600,
              top: 20,
            ),
            CustomText(
              top: 4,
              textAlign: TextAlign.start,
              text: "Authentic leather with gold hardware, excellent condition",
              fontSize: 14,
              fontWeight: FontWeight.w400,
              maxLines: 2,
            ),
            Row(
              children: [
                CustomText(
                  text: "\$285",
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary3,
                  right: 20,
                ),
                CustomText(
                  text: "\$350",
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  decoration: TextDecoration.lineThrough,
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  Icons.location_on_rounded,
                  size: 20,
                  color: AppColors.white,
                ),
                CustomText(
                  text: "Brooklyn, NY • 2.3 miles away",
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                CustomNetworkImage(
                  imageUrl: AppConstants.girlsPhoto,
                  height: 50,
                  width: 50,
                  boxShape: BoxShape.circle,
                ),
                SizedBox(width: 10,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: "Sarah Mitchell",fontSize: 14,fontWeight: FontWeight.w500,),
                    CustomText(text: "Active 2 hours ago",fontSize: 12,fontWeight: FontWeight.w400,),
                  ],
                ),
                SizedBox(width: 20,),
                Icon(Icons.verified_user,color: AppColors.primary3,size: 12,),
                CustomText(
                  left: 4,
                  text: "Verified",
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primary3,
                ),
              ],
            ),
            SizedBox(height: 20),
            Container(
              width: MediaQuery.sizeOf(context).width,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                border: Border.all(color: AppColors.primary3,width: 2)
              ),
              child: Center(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.message,size: 22,color: AppColors.primary3,),
                    SizedBox(width: 10,),
                    CustomText(text: "Contact Seller",fontSize: 18,fontWeight: FontWeight.w600,color: AppColors.primary3,)
                  ],
                ),
              ),
            ),
           SizedBox(height: 20,),
           Row(
             children: [
               Flexible(
                 child: Container(
                   width: MediaQuery.sizeOf(context).width,
                   padding: EdgeInsets.all(10),
                   decoration: BoxDecoration(
                       color: AppColors.primary3,
                       borderRadius: BorderRadius.all(Radius.circular(10)),

                   ),
                   child: Center(
                     child: Row(
                       crossAxisAlignment: CrossAxisAlignment.center,
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Icon(Icons.mobile_screen_share_outlined,size: 20,color: AppColors.white,),
                         SizedBox(width: 10,),
                         CustomText(text: "Share",fontSize: 18,fontWeight: FontWeight.w400,color: AppColors.white,)
                       ],
                     ),
                   ),
                 ),
               ),
               SizedBox(width: 10,),
               Flexible(
                 child: Container(
                   width: MediaQuery.sizeOf(context).width,
                   padding: EdgeInsets.all(10),
                   decoration: BoxDecoration(
                     color: AppColors.primary3,
                     borderRadius: BorderRadius.all(Radius.circular(10)),

                   ),
                   child: Center(
                     child: Row(
                       crossAxisAlignment: CrossAxisAlignment.center,
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Icon(Icons.save_alt,size: 20,color: AppColors.white,),
                         SizedBox(width: 10,),
                         CustomText(text: "Save",fontSize: 18,fontWeight: FontWeight.w400,color: AppColors.white,)
                       ],
                     ),
                   ),
                 ),
               ),
             ],
           ),

          ],
        ),
      ),
    );
  }
}
