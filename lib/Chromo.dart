import 'package:ai_spa/DialogFav.dart';
import 'package:ai_spa/headerData.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'MyProvider.dart';
import 'httpnetwork.dart';

class Chromo extends StatefulWidget {
  final ScrollController controller;
  const Chromo({super.key,required this.controller});

  @override
  State<Chromo> createState() => _ChromoState();
}

class _ChromoState extends State<Chromo> {

  List ichoose = List<bool>.filled(16, false, growable: false); // [0, 0, 0]
  final int count =16;
  String modeIspa = "UNIVERSE COLOR";
  final myhttp =const HttpNetwork();
  String ipServer = "";


  final List<String> listTitle = [
    "AURORA\nSENSES",
    "VIOLET\nSPA",
    "DEEP\nBLUE\nSEA",
    "SPACE\nOF\nLOVE",
    "YELLOW\nSTONE\nSPRING",
    "PURPLE\nSKY\nLINE",
    "LEKE\nEVEREST",
    "ORANGE\nJUICE\nSOAK",
    "AMERALD\nLAGOON",
    "BEACH\nOF\nLOVE",
    "SUNRISE\nCLOUD",
    "SUNSET\nLONELY",
    "RELAX",
    "ACTIVE",
    "SMOOTH",
    "CIRCLE"
  ];
  final List<String> imageMode = [
    "assets/chromo2.png",
    "assets/chromo11.png",
    "assets/chromo3.png",
    "assets/chromo4.png",
    "assets/chromo12.png",
    "assets/chromo7.png",
    "assets/chromo1.png",
    "assets/chromo10.png",
    "assets/chromo8.png",
    "assets/chromo6.png",
    "assets/chromo9.png",
    "assets/chromo5.png",
    "assets/chromo13.png",
    "assets/chromo14.png",
    "assets/chromo15.png",
    "assets/chromo16.png",
  ];
  void listen(){
if(widget.controller.position.maxScrollExtent-widget.controller.offset<360){
  setState(() {
    modeIspa = "I- COLOR";
  });
}else if(modeIspa != "UNIVERSE COLOR"){
  setState(() {
    modeIspa = "UNIVERSE COLOR";
  });
}
  }
  void sendFavorite(int i){
    String  command = "D${i+1}";
    myhttp.PutFav(ipServer,"/favorite-mode",command);
  }
  void onClick(int i){
   String  command = "D${i+1}";
   myhttp.Put(ipServer,command);
  }
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(listen);
    ipServer =Provider.of<MyProvider>(context, listen: false).ip;
  }
  @override
  void dispose() {
    widget.controller.removeListener(listen);
    // TODO: implement dispose
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          image: DecorationImage(image:AssetImage(
            "assets/chromoBackground.jpg",
          ), fit: BoxFit.cover),
        ),
        child: Column(
          children: [
            Container(
                height: 175.0,
                padding: const EdgeInsets.only(top: 40, left: 8, right: 8, bottom: 0),
                width: double.infinity,
                alignment: Alignment.center,
          decoration: BoxDecoration(
            // color: Colors.amber
              gradient: LinearGradient(
                begin:Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black,
                  Colors.black.withOpacity(0),
                ],
              ),
          ),
                child:  HeaderData(title:modeIspa)),
            Expanded(
              flex: 1,
              child: ListView.builder(
                padding:const EdgeInsets.symmetric(vertical: 16.0),
                controller: widget.controller,
                itemCount: count,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                      // onLongPress: ()=>showDialog(context: context,builder:(context)=>DialogFav() ),
                      onTap: () {
                        onClick(index);
                        setState(() {
                          ichoose = List<bool>.filled(count, false, growable: false);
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
                style: TextStyle(fontSize: 30,color:ichoose[index]?Colors.white:Colors.white54),
                children: <TextSpan>[
                  TextSpan(
                      text: listTitle[index],
                      style:
                      const TextStyle(fontSize: 14, fontWeight: FontWeight.w200)),
                ],
              ),
            )),
        AnimatedContainer(
          height: 130.0 * (ichoose[index]?1.3:1.0),
          width: 200.0 * (ichoose[index]?1.3:1.0),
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
