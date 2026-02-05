import 'package:flutter/material.dart';
import 'package:islami_app_c17_mon/OnBoarding/dot_indcator.dart';
import 'package:islami_app_c17_mon/OnBoarding/on_boarding_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../layout/layout_view.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  static const String routeName = "on_boarding_screen";

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  @override
  void initState() {
    _pageController.addListener(() {
      currentIndex = _pageController.page!.toInt();
      setState(() {});
    });

    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Image.asset(
              "assets/images/header_logo_img.png",
              width: 291,
              height: 171,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 50),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Image.asset(
                        OnBoardingList[index].imagePath,
                        width: 430,
                        height: 400,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: size.height * 0.03),
                      Text(
                        OnBoardingList[index].title,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Janna",
                          color: Color(0xffE2BE7F),
                        ),
                      ),
                      SizedBox(height: size.height * 0.03),
                      Padding(
                        padding: EdgeInsets.all(15),
                        child: Text(
                          OnBoardingList[index].description!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Janna",
                            color: Color(0xffE2BE7F),
                          ),
                        ),
                      ),
                    ],
                  );
                },
                itemCount: OnBoardingList.length,
              ),
            ),
            // const Spacer()
            Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed:
                          currentIndex != 0
                              ? () {
                                _pageController.animateToPage(
                                  currentIndex - 1,
                                  duration: const Duration(microseconds: 300),
                                  curve: Curves.bounceInOut,
                                );
                              }
                              : null,
                      child: Text(
                        currentIndex != 0 ? "Back" : "",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Janna",
                          color: Color(0xffE2BE7F),
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        if (currentIndex == OnBoardingList.length - 1) {
                          SharedPreferences prefs = await SharedPreferences.getInstance();
                          await prefs.setBool('seenOnBoarding', true);

                          Navigator.pushReplacementNamed(context, LayoutView.routeName);
                        } else {
                          _pageController.animateToPage(
                            currentIndex + 1,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      child: Text(
                        currentIndex != OnBoardingList.length - 1
                            ? "Next"
                            : "Finish",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Janna",
                          color: Color(0xffE2BE7F),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DotIndcator(active: currentIndex == 0),
                    DotIndcator(active: currentIndex == 1),
                    DotIndcator(active: currentIndex == 2),
                    DotIndcator(active: currentIndex == 3),
                    DotIndcator(active: currentIndex == 4),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
