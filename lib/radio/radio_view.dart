import 'package:flutter/material.dart';
import 'package:islami_app_c17_mon/core/gen/assets.gen.dart';

import 'model_item_radio/radio_item.dart';

class RadioView extends StatelessWidget {
  const RadioView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.radioBackgroundImg.provider(),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 20,
                ),
                child: Assets.images.headerLogoImg.image(),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xB3202020),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TabBar(
                          labelStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicator: BoxDecoration(
                            color: Color(0xffE2BE7F),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          dividerColor: Colors.transparent,
                          labelColor: Colors.black,
                          unselectedLabelColor: Colors.white,
                          tabs: const [
                            Tab(child: Text("Radio")),
                            Tab(child: Text("Reciters")),
                          ],
                        ),
                      ),
                      Expanded(
                       child: TabBarView(
                           children: [
                            ListView.builder(
                              itemBuilder: (context, index) => RadioItem(),
                              itemCount: 10,
                            ),

                             ListView.builder(
                               itemBuilder: (context, index) => RadioItem(),
                               itemCount: 10,
                             ),

                            // const Center(child: Text("Radio")),
                            // const Center(child: Text("Reciters")),
                          ],
                        ),
                      ),
                    ],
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
