import 'package:flutter/material.dart';

import '../../../../../utils/helpers/helper_functions.dart';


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
