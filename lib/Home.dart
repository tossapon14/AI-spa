import 'dart:async';
import 'dart:convert';

import 'package:ai_spa/CardFavorite.dart';
import 'package:ai_spa/CardMode.dart';
import 'package:ai_spa/CardTarget.dart';
import 'package:ai_spa/myPainter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'headerData.dart';
import 'httpnetwork.dart';
import 'MyProvider.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final myhttp =const HttpNetwork();
  Timer? intervalId;
  double _currentTemperature = 3;
  String ipServer ="";
  final mymodeMemory = [
    "assets/hlt02.png",
    "assets/h01.png",
    "assets/hlt01.png",
    "assets/h02.png",
    "assets/chromo3.png",
    "assets/h08.png",
  ];
  final title = <Map<String, String>>[
    {"text1": "My ISpa", "subtext": "","tab":"10"},
    {"text1": "HEAVEN", "subtext": "ON EARTH","tab":"3"},
    {"text1": "", "subtext": "ON EARTH","tab":"4"},
    {"text1": "BALI", "subtext": "","tab":"2"},
    {"text1": "Deep blue", "subtext": "SEA","tab":"2"},

  ];
  void onSlider(int i){
    String command = "E${i+1}";
    myhttp.Put(ipServer,command);
  }
  String waterDrop = "assets/drop1.png";
  String dropNum = "M1";
  void onClickWaterDrop(){
        // dropNum++;
        // if(dropNum>3){
        //   dropNum = 1;
        // }
        //
    String command = dropNum;
    dropNum =  dropNum == "M1"?"M2":"M1";
    myhttp.Put(ipServer,command);
  }
  Future<void> onLoad() async {
    String dropNum = "1";
    final res = myhttp.Get(ipServer, "/mode/1");
    await res.then((value) {
      dropNum = jsonDecode(value.body)[0]["mode"][1];
      setState(() {
        waterDrop ="assets/drop$dropNum.png";});
    }).catchError((_) {});
  }
  @override
  void initState() {
    super.initState();
    ipServer =Provider.of<MyProvider>(context, listen: false).ip;
    onLoad();
    intervalId = Timer.periodic(const Duration(seconds: 3), (_) {
      onLoad();
    });
  }
  @override
  void dispose() {
    // TODO: implement dispose
    if (intervalId!.isActive) {
      intervalId!.cancel();
    }
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.width*1.15,//500,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                    "assets/waterEmtry.jpg",
                  ),
                  fit: BoxFit.fitWidth,
                  alignment: Alignment.topCenter),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                    height: 175.0,
                    padding: const EdgeInsets.only(
                        top: 40, left: 8, right: 8, bottom: 0),
                    width: double.infinity,
                    alignment: Alignment.center,
                    child: const HeaderData()),
                GestureDetector(
                    onTap: onClickWaterDrop,
                    child: Image.asset(waterDrop)),
                SizedBox(
                  height: 130,
                  // color:Colors.black12,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CustomPaint(
                        size: const Size(250, 50),
                        painter: MyPainter(),
                      ),
                      Container(
                        height: 10,
                        width: 300,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [
                            Colors.red,
                            Colors.yellow,
                            Colors.blue,
                          ]),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 0.0,
                            thumbColor: Colors.white,
                            overlayColor: Colors.white.withAlpha(1),
                            overlayShape: const RoundSliderOverlayShape(
                                overlayRadius: 0.0),
                          ),
                          child: Slider(
                            min: 0,
                            max: 4,
                            divisions: 4,
                            onChangeEnd: (value) =>onSlider(value.toInt()),
                            value: _currentTemperature,
                            onChanged: (value) {
                              setState(() => _currentTemperature = value);
                            },
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.account_circle_outlined,
                      size: 30,
                    ),
                    const SizedBox(width: 5),
                    Text(Provider.of<MyProvider>(context, listen: false).name)
                  ],
                ),
                const Row(
                  children: [
                    Text('model: Island'),
                    SizedBox(width: 5),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    )
                  ],
                )
              ],
            ),
          ),
          SizedBox(
            height: 230,
            // color: Colors.indigoAccent,
            child: ListView(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                scrollDirection: Axis.horizontal,
                children: [
               if(Provider.of<MyProvider>(context, listen: false).name !="ispa")   CardMode(
                    title: title[0]["text1"]!,
                    subtitle: title[0]["subtext"]!,
                    image: mymodeMemory[0],
                    tab: int.parse(title[0]["tab"]!),
                  ),
                  CardMode(
                    title: title[1]["text1"]!,
                    subtitle: title[1]["subtext"]!,
                    image: mymodeMemory[1],
                    tab: int.parse(title[1]["tab"]!),
                  ),
                  CardMode(
                    title: title[2]["text1"]!,
                    subtitle: title[2]["subtext"]!,
                    image: mymodeMemory[2],
                    tab: int.parse(title[2]["tab"]!),
                  ),
                  CardMode(
                    title: title[3]["text1"]!,
                    subtitle: title[3]["subtext"]!,
                    image: mymodeMemory[3],
                    tab: int.parse(title[3]["tab"]!),
                  ),
                  CardMode(
                    title: title[4]["text1"]!,
                    subtitle: title[4]["subtext"]!,
                    image: mymodeMemory[4],
                    tab: int.parse(title[4]["tab"]!),
                  ),
                  const CardFavorite(),
                  const CardTarget(),
                ]),
          )
        ],
      ),
    );
  }
}
