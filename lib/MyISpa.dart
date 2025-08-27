import 'package:ai_spa/httpnetwork.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'MyProvider.dart';
import 'headerData.dart';

class MyISpa extends StatefulWidget {
  const MyISpa({super.key});

  @override
  State<MyISpa> createState() => _MyISpaState();
}

class _MyISpaState extends State<MyISpa> {
  double value1 = 0;
  double value2 = 0;
  double value3 = 1;
  bool play = false;
  List<bool> modeDefault = List.filled(4, false);
  final myhttp = const HttpNetwork();
  String ipServer = "";
  void onClick() {
    String command = play ? "C1" : "C2";
    myhttp.Put(ipServer, command);
  }

  void onClickMode(int inx) {
    final List<String> command = [
      "F1",
      "F2",
      "F3",
      "F4",
      "F5",
      "F6",
      "F7",
      "F8"
    ];
    myhttp.Put(ipServer, command[inx]);
  }

  void onClickSlider(String mode, int inx) {
    String cmd = "";
    switch (mode) {
      case "hydro":
        cmd = "I$inx";
        break;
      case "ozone":
        cmd = "J$inx";
        break;
      case "chromo":
        cmd = "K${inx + 1}";
        break;
    }
    myhttp.Put(ipServer, cmd);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ipServer = Provider.of<MyProvider>(context, listen: false).ip;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(children: [
        Container(
            width: MediaQuery.of(context).size.width,
            height: 510,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                    "assets/waterFull.jpg",
                  ),
                  fit: BoxFit.fitWidth,
                  alignment: Alignment.topCenter),
            ),
            child: SingleChildScrollView(
              child:
                  Column(mainAxisAlignment: MainAxisAlignment.start, children: [
                Container(
                    height: 175.0,
                    padding: const EdgeInsets.only(
                        top: 40, left: 8, right: 8, bottom: 0),
                    width: double.infinity,
                    alignment: Alignment.center,
                    child: const HeaderData()),
                const SizedBox(
                  height: 80,
                ),
                IconButton(
                    onPressed: () {
                      onClick();
                      setState(() {
                        play = !play;
                      });
                    },
                    icon: Image.asset(
                        play ? "assets/play.png" : "assets/pause.png"))
              ]),
            )),
        const SizedBox(
          height: 20,
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              SizedBox(
                width: 350,
                height: 50,
                child: Stack(
                  children: [
                    const Positioned(
                        right: 20,
                        child: Text(
                          "HYDRO THERMAL",
                          style: TextStyle(fontWeight: FontWeight.w300),
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                            onTap: () {
                              double value = 0;
                              if (value1 == 0.0) {
                                value = 2.0;
                                onClickSlider("hydro", 2);
                              } else {
                                value = 0.0;
                                onClickSlider("hydro", 0);
                              }
                              setState(() {
                                value1 = value;
                              });
                            },
                            child: Image.asset(
                              "assets/wifi.png",
                              width: 24,
                              fit: BoxFit.fitWidth,
                            )),
                        const SizedBox(
                          width: 20,
                        ),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: const Color(0xFF00FFFF),
                            inactiveTrackColor: Colors.black,
                            trackHeight: 8.0,
                            thumbColor: const Color(0xFF11FFEA),
                            overlayShape: const RoundSliderOverlayShape(
                                overlayRadius: 0.0),
                          ),
                          child: SizedBox(
                            width: 300,
                            child: Slider(
                              value: value1,
                              min: 0,
                              max: 5,
                              onChangeEnd: (value) =>
                                  onClickSlider("hydro", value.toInt()),
                              divisions: 5,
                              onChanged: (double value) {
                                setState(() {
                                  value1 = value;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 350,
                height: 50,
                child: Stack(
                  children: [
                    const Positioned(
                        right: 20,
                        child: Text(
                          "OZONE BUBBLE",
                          style: TextStyle(fontWeight: FontWeight.w300),
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                            onTap: () {
                              double value = 0;
                              if (value2 == 0.0) {
                                value = 2.0;
                                onClickSlider("ozone", 2);
                              } else {
                                value = 0.0;
                                onClickSlider("ozone", 0);
                              }
                              setState(() {
                                value2 = value;
                              });
                            },
                            child: Image.asset(
                              "assets/bubbleSlider.png",
                              width: 24,
                              fit: BoxFit.fitWidth,
                            )),
                        const SizedBox(
                          width: 20,
                        ),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: const Color(0xFF00FFFF),
                            inactiveTrackColor: Colors.black,
                            trackHeight: 8.0,
                            thumbColor: const Color(0xFF11FFEA),
                            overlayShape: const RoundSliderOverlayShape(
                                overlayRadius: 0.0),
                          ),
                          child: SizedBox(
                            width: 300,
                            child: Slider(
                              value: value2,
                              min: 0,
                              max: 5,
                              onChangeEnd: (value) =>
                                  onClickSlider("ozone", value.toInt()),
                              onChanged: (double value) {
                                setState(() {
                                  value2 = value;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                // color: Colors.orange,
                width: 350,
                height: 50,
                child: Stack(
                  children: [
                    const Positioned(
                        right: 20,
                        child: Text(
                          "CHROMO THERAPY",
                          style: TextStyle(fontWeight: FontWeight.w300),
                        )),
                    Positioned(
                      top: 16,
                      left: 2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/sun.png",
                            width: 24,
                            fit: BoxFit.fitWidth,
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          SizedBox(
                            // color: Colors.orange,
                            width: 300,
                            child: Stack(
                              children: [
                                Container(
                                  height: 10,
                                  width: 280,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 8),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(colors: [
                                      Colors.green,
                                      Colors.yellow,
                                      Colors.red,
                                      Colors.pink,
                                      Colors.white,
                                      Colors.blue,
                                    ]),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                Positioned.fill(
                                    child: SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                    trackHeight: 0.0,
                                    thumbColor: Colors.white,
                                    overlayColor: Colors.white.withAlpha(1),
                                    overlayShape: const RoundSliderOverlayShape(
                                        overlayRadius: 0.0),
                                  ),
                                  child: Slider(
                                    value: value3,
                                    min: 1,
                                    max: 29,
                                    onChangeEnd: (value) =>
                                        onClickSlider("chromo", value.toInt()),
                                    onChanged: (value) {
                                      setState(() => value3 = value);
                                    },
                                  ),
                                ))
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.only(top: 32),
                height: 200,
                width: MediaQuery.of(context).size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    iconButton(0, "assets/aroma1.png", "assets/aroma2.png"),
                    iconButton(1, "assets/bubble1.png", "assets/bubble2.png"),
                    iconButton(
                        2, "assets/waterfall1.png", "assets/waterfall2.png"),
                    iconButton(3, "assets/jet1.png", "assets/jet2.png"),
                  ],
                ),
              )
            ],
          ),
        ),
      ]),
    );
  }

  Image iconImage(String img) => Image.asset(img, height: 50);
  IconButton iconButton(int index, String img, imgfade) => IconButton(
        icon: Image.asset(modeDefault[index] ? img : imgfade, height: 50),
        onPressed: () {
          for (int i = 0; i < 4; i++) {
            if (i == index) {
              modeDefault[index] = !modeDefault[index];
              if (modeDefault[index]) {
                onClickMode(index);
              } else {
                onClickMode(index + 4);
              }
            }else{
              modeDefault[i] = false;
            }

          }
          setState(() {
            modeDefault;
          });
        },
      );
}
