import 'package:flutter/material.dart';
import 'package:islami_app_c17_mon/core/gen/assets.gen.dart';

class SebhaView extends StatefulWidget {

  SebhaView({super.key});

  @override
  State<SebhaView> createState() => _SebhaViewState();
}

class _SebhaViewState extends State<SebhaView> {
  List<String> zekrlist = [
    "سبحان الله",
    "الحمد لله",
    "الله اكبر",
  ];
  int index = 0;
  int counter = 0;
  int angle = 0;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.sbehaBackgroundImg.provider(),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
              child: Assets.images.headerLogoImg.image(),
            ),
            Text(
              "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
              style: TextStyle(fontFamily: "Janna", fontSize: 36),
            ),
            const SizedBox(height: 10),
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Image.asset(
                  "assets/images/sbeha_hid.png",
                  width: 120,
                  height: 100,
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: size.height * 0.09),
                      child: GestureDetector(
                        onTap: (){
                          counter++;
                          angle++;
                          if(counter%33 == 0){
                            index++;
                            if(index == zekrlist.length){
                              index = 0;
                              counter=0;
                            }
                          }
                          setState(() {

                          });
                        },
                        child: Transform.rotate(
                          angle: angle/2,
                          child: Image.asset(
                            "assets/images/SebhaBody.png",
                            width: 379,
                            height: 381,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 70.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(zekrlist[index],style: TextStyle(fontFamily: "Janna", fontSize: 36)),
                          Text("$counter",style: TextStyle(fontFamily: "Janna", fontSize: 36)),
                        ],
                      ),
                    )
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
