import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'DialogFav.dart';
import 'MyProvider.dart';
import 'headerData.dart';
import 'httpnetwork.dart';

class Holistic extends StatefulWidget {
  final ScrollController controller;
  const Holistic({super.key,required this.controller});

  @override
  State<Holistic> createState() => _HolisticState();
}

class _HolisticState extends State<Holistic> {
  final int count =15;
  final myhttp =const HttpNetwork();
  String ipServer = "";
  final List<String> listTitle = [
    "RELEX MIND",
    "DEEP CALM",
    "BEAUTY\nSPA",
    "REFRESH\nSKIN",
    "SLIM BODY",
    "CALORIES\nBURN",
    "WARMUP",
    "ACTIVE",
    "FINESS",
    "CADIO",
    "COOL\nDOWN",
    "YOGA",
    "AEROBIC",
    "INTERVAL\nTRAINING",
    "CONTINUOUS"
  ];
  List ichoose = List<bool>.filled(15, false, growable: false); // [0, 0, 0]
  final List<String> imageMode = [
    "assets/hlt01.png",
    "assets/hlt02.png",
    "assets/hlt03.png",
    "assets/hlt04.png",
    "assets/hlt05.png",
    "assets/hlt06.png",
    "assets/hlt07.png",
    "assets/hlt08.png",
    "assets/hlt09.png",
    "assets/hlt10.png",
    "assets/hlt11.png",
    "assets/hlt12.png",
    "assets/hlt13.png",
    "assets/hlt14.png",
    "assets/hlt15.png",
  ];
  void onClick(int i){
   String command ="B${i+1}";
   myhttp.Put(ipServer,command);
  }
  void sendFavorite(int i){
    String  command = "B${i+1}";
    myhttp.PutFav(ipServer,"/favorite-mode",command);
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ipServer =Provider.of<MyProvider>(context, listen: false).ip;

  }

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(
                "assets/holisticBackground.jpg",
              ),
              fit: BoxFit.cover),
        ),
        child: Column(
          children: [
            Container(
                height: 175.0,
                padding: const EdgeInsets.only(
                    top: 40, left: 8, right: 8, bottom: 0),
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  // color: Colors.amber
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black,
                      Colors.black.withOpacity(0),
                    ],
                  ),
                ),
                child: const HeaderData(title: "Fitness @ home",)),
            Expanded(
              flex: 1,
              child: ListView.builder(
                padding:const EdgeInsets.symmetric(vertical: 16.0),
                controller: widget.controller,
                itemCount: count,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                      onTap: () {
                        setState(() {
                          onClick(index);
                          ichoose =
                              List<bool>.filled(15, false, growable: false);
                          ichoose[index] = true;
                        });
                      },
                      child: _rowOfImage(index,context));
                },
              ),
            ),
          ],
        ));
  }

  Row _rowOfImage(int index,BuildContext cxt) {
    int number = index + 1;
    String numberStr = number < 10 ? "0$number\n" : "$number\n";
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
            width: 120,
            height: 80,
            padding: const EdgeInsets.only(left: 50),
            // color:Colors.white,
            child: RichText(
              text: TextSpan(
                text: numberStr,
                style: TextStyle(
                    fontSize: 30,
                    color: ichoose[index] ? Colors.white : Colors.white54),
                children: <TextSpan>[
                  TextSpan(
                      text: listTitle[index],
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w200)),
                ],
              ),
            )),
        AnimatedContainer(
          height: 130.0 * (ichoose[index] ? 1.3 : 1.0),
          width: 200.0 * (ichoose[index] ? 1.3 : 1.0),
          curve: Curves.fastOutSlowIn,
          duration: const Duration(milliseconds: 500),
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(imageMode[index]), fit: BoxFit.contain),
          ),
          alignment: Alignment.topRight,
          // padding: EdgeInsets.only(top:8,right:8),
          child: IconButton(
            iconSize: 24,
            icon: const Icon(Icons.linear_scale,color:Colors.cyanAccent),
            onPressed: () =>showDialog(context: cxt,builder: (cxt)=>DialogFav(favorite: {"index": index,"number":numberStr,"name":listTitle[index],"image":imageMode[index]},sendFavorite: sendFavorite,)),
          ),
        ),
      ],
    );
  }
}
