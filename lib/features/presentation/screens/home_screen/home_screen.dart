import 'package:ai_assistance/features/data/services/openai_services.dart';
import 'package:ai_assistance/features/presentation/screens/home_screen/widgets/container_content.dart';
import 'package:ai_assistance/utils/constants/colors.dart';
import 'package:ai_assistance/utils/constants/image_strings.dart';
import 'package:ai_assistance/utils/constants/sizes.dart';
import 'package:ai_assistance/utils/constants/text_strings.dart';
import 'package:ai_assistance/utils/helpers/helper_functions.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final speechToText = SpeechToText();
  final flutterTts = FlutterTts();
  String lastWords = '';
  final OpenAIService openAIService = OpenAIService();
  String? generatedContent;
  String? generatedImageUrl;
  int start = 200;
  int delay = 200;

  @override
  void initState() {
    initSpeechToText();
    initTextToSpeech();
    super.initState();
  }

  Future<void> initSpeechToText() async {
    await speechToText.initialize();
    setState(() {});
  }

  Future<void> initTextToSpeech() async {
    await flutterTts.setSharedInstance(true);
    setState(() {});
  }

  /// Each time to start a speech recognition session
  Future<void> startListening() async {
    await speechToText.listen(onResult: onSpeechResult);
    setState(() {});
  }

  Future<void> stopListening() async {
    await speechToText.stop();
    setState(() {});
  }

  void onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      lastWords = result.recognizedWords;
    });
  }

  Future<void> systemSpeak(String content) async {
    await flutterTts.speak(content);
  }

  @override
  void dispose() {
    speechToText.stop();
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white24,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: Icon(
          Icons.menu,
          size: ZohSizes.spaceBtwSections,
          color: Colors.black,
        ),
        title: BounceInDown(
          child: Text(
            'Zoh AI',
            style: Theme.of(context).textTheme.bodyLarge!.apply(
              fontFamily: 'IBM_Plex_Sans',
              color: Colors.black,
            ),
          ),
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
              BounceInDown(
                child: Center(
                  child: Image(
                    image: AssetImage(ZohImageString.splashImage),
                    height: ZohHelperFunction.screenHeight() * .15,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: ZohSizes.defaultSpace),
              FadeInRight(
                child: Visibility(
                  visible: generatedImageUrl == null,
                  child: Container(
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
                        generatedContent == null
                            ? ZohTextString.welcome
                            : generatedContent!,
                        textAlign: TextAlign.center,
                        style:
                            generatedContent == null
                                ? Theme.of(context).textTheme.bodyLarge!.apply(
                                  fontFamily: 'Poppins',
                                  color: Colors.black,
                                )
                                : Theme.of(context).textTheme.bodyMedium!.apply(
                                  fontFamily: 'Poppins',
                                  color: Colors.black,
                                ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: ZohSizes.spaceBtwZoh),
              if (generatedImageUrl != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(ZohSizes.md),
                  child: Image.network(generatedImageUrl!),
                ),
              SlideInLeft(
                child: Visibility(
                  visible: generatedContent == null && generatedImageUrl == null,
                  child: Text(
                    'Features Available',
                    style: TextStyle(
                      fontFamily: 'IBM_Plex_Sans',
                      fontWeight: FontWeight.bold,
                      fontSize: ZohSizes.spaceBtwZoh,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              SizedBox(height: ZohSizes.md),

              Visibility(
                visible: generatedContent == null && generatedImageUrl == null,
                child: Column(
                  children: [
                    SlideInRight(
                      delay: Duration(milliseconds: start),
                      child: Material(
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
                    ),

                    SizedBox(height: ZohSizes.md),

                    SlideInLeft(
                      delay: Duration(milliseconds: start + delay),
                      child: Material(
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
                    ),

                    SizedBox(height: ZohSizes.md),

                    SlideInRight(
                      delay: Duration(milliseconds: start + 2 * delay),
                      child: Material(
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
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: ZoomIn(
        child: FloatingActionButton(
          onPressed: () async {
            if (await speechToText.hasPermission && speechToText.isNotListening) {
              await startListening();
            } else if (speechToText.isListening) {
              final speech = await openAIService.isArtPrompAPI(lastWords);
              if (speech.contains('https')) {
                generatedImageUrl = speech;
                generatedContent = null;
                setState(() {});
              } else {
                generatedImageUrl = null;
                generatedContent = speech;
                setState(() {});
                await systemSpeak(speech);
              }
              await systemSpeak(speech);
              await stopListening();
            } else {
              initSpeechToText();
            }
          },
          backgroundColor: ZohColors.primaryColor,
          child: Icon(speechToText.isListening ? Icons.stop : Icons.mic, color: Colors.white),
        ),
      ),
    );
  }
}
