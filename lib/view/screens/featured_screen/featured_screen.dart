import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:jeo_app/utils/app_colors/app_colors.dart';
import 'package:jeo_app/utils/app_const/app_const.dart';
import 'package:jeo_app/utils/app_icons/app_icons.dart';
import 'package:jeo_app/view/components/custom_nav_bar/navbar.dart';
import 'package:jeo_app/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:jeo_app/view/components/custom_text/custom_text.dart';
import 'package:jeo_app/view/components/custom_text_field/custom_text_field.dart';
import 'package:jeo_app/view/screens/featured_screen/widgets/custom_Categories.dart';

import '../../../core/app_routes/app_routes.dart';

class FeaturedScreen extends StatelessWidget {
  const FeaturedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 70),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: CustomTextField(
                hintText: "Search marketplace...",
                hintStyle: TextStyle(color: Color(0xffADAEBC)),
                fillColor: Color(0xff1F2937),
                prefixIcon: Icon(Icons.search, color: AppColors.primary3),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  SizedBox(height: 10),
              
                  ///========== Featured =============
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "Featured",
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        TextButton(
                          onPressed: () {},
                          child: CustomText(
                            text: "View All",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primary3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
              
                  ///============ Card==========
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(3, (value) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Container(
                            padding: EdgeInsets.all(16),
                            width: MediaQuery.sizeOf(context).width / 1.4,
                            decoration: BoxDecoration(
                              color: AppColors.primary2,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomNetworkImage(
                                  imageUrl: AppConstants.allSportsImage,
                                  height: 200,
                                  width: MediaQuery.sizeOf(context).width / 1.4,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      text: "Vintage Camera",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    CustomText(
                                      text: "\$450",
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary3,
                                    ),
                                  ],
                                ),
                                CustomText(
                                  text: "Professional grade, mint condition",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textClr2,
                                  bottom: 4,
                                  top: 4,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_rounded,
                                      color: AppColors.primary3,
                                      size: 18,
                                    ),
                                    CustomText(
                                      text: "2.3 mi away",
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.textClr2,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
              
                  ///================= Categories =========
                  CustomText(
                    textAlign: TextAlign.start,
                    text: "Categories",
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    left: 20,
                    top: 20,
                    bottom: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          CustomCategories(),
                          CustomCategories(
                            imageSrc: AppIcons.categoritesArt,
                            name: "Art",
                          ),
                          CustomCategories(
                            imageSrc: AppIcons.categoritesTech,
                            name: "Tech",
                          ),
                          CustomCategories(
                            imageSrc: AppIcons.categoritesFunicher,
                            name: "Furniture",
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  ///=============== Nearby Items ========
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "Nearby Items",
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.location_searching,
                              size: 20,
                              color: AppColors.primary3,
                            ),
                            CustomText(
                              text: "2.5 mi",
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primary3,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  ///======== Grid View
                  GridView.builder(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: .5,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 4,
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        onTap: (){
                          Get.toNamed(AppRoutes.featuredDetailsScreen);
                        },
                        child: Container(
                          padding: EdgeInsets.all(16),
                          width: MediaQuery.sizeOf(context).width /2.1,
                          decoration: BoxDecoration(
                            color: AppColors.primary2,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomNetworkImage(
                                imageUrl: AppConstants.allSportsImage,
                                height: 200,
                                width: MediaQuery.sizeOf(context).width /2.1,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              SizedBox(height: 10),
                              CustomText(
                                text: "Vintage Camera",
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                bottom: 10,
                              ),
                              CustomText(
                                text: "\$450",
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary3,
                                bottom: 6,
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_rounded,
                                    color: AppColors.primary3,
                                    size: 18,
                                  ),
                                  CustomText(
                                    text: "2.3 mi away",
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textClr2,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Navbar(currentIndex: 2),
    );
  }
}



