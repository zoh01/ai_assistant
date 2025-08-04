import 'package:ai_assistance/features/domain/models/onboarding_model.dart';
import 'package:ai_assistance/features/presentation/screens/home_screen/home_screen.dart';
import 'package:ai_assistance/utils/constants/colors.dart';
import 'package:ai_assistance/utils/constants/image_strings.dart';
import 'package:ai_assistance/utils/constants/sizes.dart';
import 'package:ai_assistance/utils/constants/text_strings.dart';
import 'package:ai_assistance/utils/helpers/helper_functions.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _pageIndex = 0;

  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  final List<OnBoardingModel> onboardingModel = [
    OnBoardingModel(
      ZohImageString.aiVoice,
      ZohTextString.aiVoice,
      ZohTextString.subText,
    ),
    OnBoardingModel(
      ZohImageString.aiImage,
      ZohTextString.aiImage,
      ZohTextString.subImage,
    ),
    OnBoardingModel(
      ZohImageString.aiText,
      ZohTextString.aiText,
      ZohTextString.subText,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(ZohSizes.md),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  itemCount: onboardingModel.length,
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _pageIndex = index;
                    });
                  },
                  itemBuilder:
                      (context, index) => OnboardingContent(
                        image: onboardingModel[index].image,
                        title: onboardingModel[index].title,
                        desc: onboardingModel[index].subTitle,
                      ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ...List.generate(
                    onboardingModel.length,
                    (index) => Padding(
                      padding: EdgeInsets.only(right: ZohSizes.xs),
                      child: DotIndicator(isActive: index == _pageIndex),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ZohSizes.spaceBtwSections,),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                      _pageController.nextPage(
                        duration: Duration(milliseconds: 400),
                        curve: Curves.ease,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ZohColors.primaryColor,
                      elevation: 5,
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_outlined,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DotIndicator extends StatelessWidget {
  const DotIndicator({super.key, this.isActive = false});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ZohSizes.sm,
      width: isActive ? ZohSizes.spaceBtwSections : ZohSizes.spaceBtwZoh,
      decoration: BoxDecoration(
        color: isActive ? ZohColors.primaryColor : Colors.grey,
        borderRadius: BorderRadius.circular(ZohSizes.xs),
      ),
    );
  }
}

class OnboardingContent extends StatelessWidget {
  const OnboardingContent({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
  });

  final String image, title, desc;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image(
          image: AssetImage(image),
          height: ZohHelperFunction.screenHeight() * .4,
        ),
        Spacer(),
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge!.copyWith(fontFamily: 'IBM_Plex_Sans'),
        ),
        Text(
          desc,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge!.copyWith(fontFamily: 'Roboto'),
        ),
        Spacer(),
      ],
    );
  }
}
