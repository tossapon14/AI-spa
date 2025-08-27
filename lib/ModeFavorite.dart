import  'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'MyProvider.dart';
import 'headerData.dart';
import 'httpnetwork.dart';

class ModeFaverite extends StatefulWidget {
  const ModeFaverite({super.key});

  @override
  State<ModeFaverite> createState() => _ModeFaveriteState();
}

class _ModeFaveriteState extends State<ModeFaverite> {
  final myhttp =const HttpNetwork();
  String ipServer = "";
  List ichoose = List<bool>.filled(5, false, growable: false); // [0, 0, 0]
  late List<Map> favMode;
  void onClick(String mode){
    myhttp.Put(ipServer,mode);
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ipServer =Provider.of<MyProvider>(context, listen: false).ip;
    favMode = Provider.of<MyProvider>(context,listen:false).favorite;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
                  child: const HeaderData(title: "MY ISPA",)),
              Expanded(
                flex: 1,
                child: ListView.builder(
                  padding:const EdgeInsets.symmetric(vertical: 16.0),
                  itemCount: favMode.length,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                        onTap: () {
                          setState(() {
                            onClick(favMode[index]['mode']);
                            ichoose =
                            List<bool>.filled(5, false, growable: false);
                            ichoose[index] = true;
                          });
                        },
                        child: _rowOfImage(index));
                  },
                ),
              ),
            ],
          )),
    );
  }

  Row _rowOfImage(int index) {
    int number = index + 1;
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
                text: number < 10 ? "0$number\n" : "$number\n",
                style: TextStyle(
                    fontSize: 30,
                    color: ichoose[index] ? Colors.white : Colors.white54),
                children: <TextSpan>[
                  TextSpan(
                      text: favMode[index]["title"],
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
                image: AssetImage(favMode[index]["pic"]), fit: BoxFit.contain),
          ),
        ),
      ],
    );
  }
}

