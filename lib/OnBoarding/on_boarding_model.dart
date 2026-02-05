import 'package:flutter/cupertino.dart';

class OnBoardingModel {
  String imagePath;
  String title;
  String description;

  OnBoardingModel({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}

final List<OnBoardingModel> OnBoardingList = [
  OnBoardingModel(
    imagePath: "assets/images/onboarding_1.png",
    title: "Welcome To Islmi App",
    description: "",
  ),
  OnBoardingModel(
    imagePath: "assets/images/onboarding_2.png",
    title: "Welcome To Islmi",
    description: "We Are Very Excited To Have You In Our Community",
  ),
  OnBoardingModel(
    imagePath: "assets/images/onboarding_3.png",
    title: "Reading the Quran",
    description: "Read, and your Lord is the Most Generous",
  ),
  OnBoardingModel(
    imagePath: "assets/images/onboarding_4.png",
    title: "Bearish",
    description: "Praise the name of your Lord, the Most High",
  ),
  OnBoardingModel(
    imagePath: "assets/images/onboarding_5.png",
    title: "Holy Quran Radio",
    description:
        "You can listen to the Holy Quran Radio through the application for free and easily",
  ),
];
