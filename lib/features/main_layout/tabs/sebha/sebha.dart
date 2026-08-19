import 'package:flutter/material.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';

class Sebha extends StatefulWidget {
  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> with SingleTickerProviderStateMixin {
  int praisesNum = 30;
  int index = 0;
  List<String> praises = [
    "سبحان الله",
    "الحمد لله",
    "لا إله إلا الله",
    "الله أكبر",
  ];
  late AnimationController _controller;
  double _turns = 0;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void rotateImage() {
    setState(() {
      _turns += 1 / 30;
      if (praisesNum > 1) {
        praisesNum--;
      } else {
        index++;
        if (index > praises.length - 1) {
          index = 0;
        }
        praisesNum = 30;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset("assets/images/Sebhe_bg.png"),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 40, left: 67, right: 64),
              child: ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [ColorsManager.darkGold, ColorsManager.lightGold],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0, 1.0],
                ).createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Image.asset("assets/images/Islami_text_background.png"),
                    Positioned(
                      top: 40,
                      child: Text(
                        "Islami",
                        style: TextStyle(
                          fontFamily: 'Kamali',
                          fontSize: 80,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Text(
              "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
              style: TextStyle(
                fontSize: 36,
                fontFamily: 'JannaLT',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Column(
              children: [
                Image.asset("assets/images/sebha's_head.png"),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedRotation(
                      turns: _turns,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      child: Image.asset("assets/images/SebhaBody 1.png"),
                    ),
                    Column(
                      spacing: 20,
                      children: [
                        Text(
                          praises[index],
                          style: TextStyle(
                            fontSize: 30,
                            fontFamily: 'JannaLT',
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            rotateImage();
                          },
                          style: TextButton.styleFrom(
                            overlayColor: ColorsManager.gold,
                          ),
                          child: Text(
                            "$praisesNum",
                            style: TextStyle(
                              fontSize: 30,
                              fontFamily: 'JannaLT',
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
