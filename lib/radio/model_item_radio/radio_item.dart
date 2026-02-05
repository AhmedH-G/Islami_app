import 'package:flutter/material.dart';

class RadioItem extends StatefulWidget {

  RadioItem({super.key});

  @override
  State<RadioItem> createState() => _RadioItemState();
}

class _RadioItemState extends State<RadioItem> {
  bool isPlay = false;
  bool isFavorite = false;
  bool isMute = false;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Container(
      margin: EdgeInsets.only(bottom: size.height * 0.02),
      width: size.width,
      height: size.height * 0.15,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xffE2BE7F),
        image: DecorationImage(
          image: AssetImage(
            isPlay ? "assets/images/soundWave.png" : "assets/images/Radio_1.png",
          ),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            "Radio Ibrahim Al-Akdar",
            style: TextStyle(color: Colors.black, fontSize: 20),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  isFavorite = !isFavorite;
                  setState(() {

                  });
                },
                icon: Icon(isFavorite ? Icons.favorite_border :Icons.favorite, size: 30, color: Colors.black),
              ),
              IconButton(
                onPressed: () {
                  isPlay = !isPlay;
                  setState(() {

                  });
                },
                icon: Icon(isPlay? Icons.pause : Icons.play_arrow, size: 40, color: Colors.black),
              ),
              IconButton(
                onPressed: () {
                  isMute = !isMute;
                  setState(() {

                  });
                },
                icon: Icon(isMute? Icons.volume_off:Icons.volume_up, size: 30, color: Colors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
