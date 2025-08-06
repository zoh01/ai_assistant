import 'package:ai_assistance/features/presentation/screens/home_screen/widgets/container_content.dart';
import 'package:ai_assistance/utils/constants/colors.dart';
import 'package:ai_assistance/utils/constants/image_strings.dart';
import 'package:ai_assistance/utils/constants/sizes.dart';
import 'package:ai_assistance/utils/constants/text_strings.dart';
import 'package:ai_assistance/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: Icon(Icons.menu, size: ZohSizes.spaceBtwSections),
        title: Text(
          'Zoh AI',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.apply(fontFamily: 'IBM_Plex_Sans'),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(ZohSizes.md),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image(
                  image: AssetImage(ZohImageString.splashImage),
                  height: ZohHelperFunction.screenHeight() * .15,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: ZohSizes.spaceBtwZoh),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: ZohColors.darkGrey,
                    width: ZohSizes.sm,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(ZohSizes.md),
                    bottomRight: Radius.circular(ZohSizes.md),
                    topRight: Radius.circular(ZohSizes.md),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: ZohSizes.sm),
                  child: Text(
                    ZohTextString.welcome,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge!.apply(
                      fontFamily: 'Poppins',
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              SizedBox(height: ZohSizes.md),
              Text(
                'Features Available',
                style: TextStyle(
                  fontFamily: 'IBM_Plex_Sans',
                  fontWeight: FontWeight.bold,
                  fontSize: ZohSizes.spaceBtwZoh,
                ),
              ),

              SizedBox(height: ZohSizes.md),

              Material(
                elevation: 5,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(ZohSizes.md),
                  bottomLeft: Radius.circular(ZohSizes.md),
                  bottomRight: Radius.circular(ZohSizes.md),
                ),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(ZohSizes.sm),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(ZohSizes.md),
                      bottomLeft: Radius.circular(ZohSizes.md),
                      bottomRight: Radius.circular(ZohSizes.md),
                    ),
                    color: ZohColors.secondaryColor,
                  ),
                  child: ContainerContent(
                    image: ZohImageString.aiText,
                    title: ZohTextString.aiText,
                    subTitle: ZohTextString.subText,
                  ),
                ),
              ),

              SizedBox(height: ZohSizes.md),

              Material(
                elevation: 5,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(ZohSizes.md),
                  bottomLeft: Radius.circular(ZohSizes.md),
                  bottomRight: Radius.circular(ZohSizes.md),
                ),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(ZohSizes.sm),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(ZohSizes.md),
                      bottomLeft: Radius.circular(ZohSizes.md),
                      bottomRight: Radius.circular(ZohSizes.md),
                    ),
                    color: ZohColors.primaryColor,
                  ),
                  child: ContainerContent(
                    image: ZohImageString.aiImage,
                    title: ZohTextString.aiImage,
                    subTitle: ZohTextString.subImage,
                  ),
                ),
              ),

              SizedBox(height: ZohSizes.md),

              Material(
                elevation: 5,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(ZohSizes.md),
                  bottomLeft: Radius.circular(ZohSizes.md),
                  bottomRight: Radius.circular(ZohSizes.md),
                ),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(ZohSizes.sm),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(ZohSizes.md),
                      bottomLeft: Radius.circular(ZohSizes.md),
                      bottomRight: Radius.circular(ZohSizes.md),
                    ),
                    color: ZohColors.accentColor,
                  ),
                  child: ContainerContent(
                    image: ZohImageString.aiVoice,
                    title: ZohTextString.aiVoice,
                    subTitle: ZohTextString.subVoice,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: ZohColors.primaryColor,
        child: Icon(Icons.mic, color: Colors.white),
      ),
    );
  }
}
