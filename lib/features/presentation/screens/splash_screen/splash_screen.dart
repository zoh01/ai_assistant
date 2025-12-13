import 'package:ai_assistance/features/presentation/screens/onboarding_screen/onboarding_screen.dart';
import 'package:ai_assistance/utils/constants/colors.dart';
import 'package:ai_assistance/utils/constants/image_strings.dart';
import 'package:ai_assistance/utils/constants/sizes.dart';
import 'package:ai_assistance/utils/constants/text_strings.dart';
import 'package:ai_assistance/utils/helpers/helper_functions.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedSplashScreen(
          nextScreen: OnboardingScreen(),
          pageTransitionType: PageTransitionType.leftToRight,
          splashTransition: SplashTransition.fadeTransition,
          animationDuration: Duration(milliseconds: 5000),
          duration: Duration.secondsPerHour,
          centered: true,
          splashIconSize: ZohHelperFunction.screenHeight() * .5,
          splash: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(
                image: AssetImage(ZohImageString.splashImage),
                height: ZohHelperFunction.screenHeight() * .3,
              ),
              SizedBox(height: ZohSizes.spaceBtwSections * 1.2),
              SizedBox(
                child: DefaultTextStyle(
                  style: TextStyle(
                    color: ZohColors.primaryColor,
                    fontFamily: 'Roboto',
                    fontSize: ZohSizes.iconXs,
                  ),
                  child: AnimatedTextKit(
                    animatedTexts: [
                      TypewriterAnimatedText(
                        ZohTextString.splashTitle,
                        speed: Durations.short1,
                      ),
                    ]
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
