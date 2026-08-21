import 'package:flutter/material.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';

class Sebha extends StatefulWidget {
  const Sebha({super.key});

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

  void praisesController() {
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
      alignment: Alignment.center,
      children: [
        Image.asset(ImageAssets.sebhaBg),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(ImageAssets.islamiLogo),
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
                Image.asset(ImageAssets.sebhaHead),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedRotation(
                      turns: _turns,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      child: Image.asset(ImageAssets.sebhaBody),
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
                            praisesController();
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
