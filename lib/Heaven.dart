import 'package:ai_spa/headerData.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'DialogFav.dart';
import 'MyProvider.dart';
import 'httpnetwork.dart';

class Heaven extends StatefulWidget {
  final ScrollController controller;
  const Heaven({super.key,required this.controller});

  @override
  State<Heaven> createState() => _HeavenState();
}

class _HeavenState extends State<Heaven> {
  final int count = 15;
  List ichoose = List<bool>.filled(15, false, growable: false);
  final myhttp =const HttpNetwork();
  String ipServer = "";
  final List<String> listTitle = [
    "OKINAWA","MALDIVE","BALI","HAWII",
    "CARIBBEAN",
    "PHUKET",
    "MIAMI",
    "LONDON",
    "PARIS",
    "NEWYORK",
    "AMSTERDAM",
    "SYDNEY",
    "ICELAND",
    "ISTANBUL",
    "RIO"
  ];
  final List<String> imageMode = [
    "assets/h01.png",
    "assets/h06.png",
    "assets/h05.png",
    "assets/h03.png",
    "assets/h02.png",
    "assets/h04.png",
    "assets/h07.png",
    "assets/h08.png",
    "assets/h09.png",
    "assets/h10.png",
    "assets/h11.png",
    "assets/h12.png",
    "assets/h13.png",
    "assets/h14.png",
    "assets/h15.png",
  ];

  void onClick(int i){
   String command = "A${i+1}";
   myhttp.Put(ipServer,command);
  }
  void sendFavorite(int i){
    String  command = "A${i+1}";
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
          image: DecorationImage(image:  AssetImage(
            "assets/heavenBackground.jpg",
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
                child: const HeaderData(title:" Welcome to heaven",)),
            Expanded(
              flex: 1,
              child: ListView.builder(
                padding:const EdgeInsets.symmetric(vertical: 16.0),
                controller: widget.controller,
                itemCount: count,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                      onTap: () {
                        onClick(index);
                        setState(() {
                         ichoose = List<bool>.filled(15, false, growable: false);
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