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
      body: Padding(
        padding: const EdgeInsets.all(ZohSizes.md),
        child: Column(
          children: [
            Center(
              child: Image(
                image: AssetImage(ZohImageString.aiImage),
                height: ZohHelperFunction.screenHeight() * .2,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: ZohSizes.spaceBtwZoh),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  color: ZohColors.primaryColor,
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
            SizedBox(height: ZohSizes.md,)
          ],
        ),
      ),
    );
  }
}
