import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'MyProvider.dart';
import 'httpnetwork.dart';

class HeaderData extends StatefulWidget {
  final String? title;
  const HeaderData({super.key, this.title});

  @override
  State<HeaderData> createState() => _HeaderDataState();
}

class _HeaderDataState extends State<HeaderData> {
  final myhttp = const HttpNetwork();
  String ipServer = "";
  Timer? intervalId;
  String onoff = "L1";
  Map<String, dynamic> dataHead = {"temp": "", "min": "", "cal": ""};
  Map<String, dynamic> myStatus = {};

  Future<void> onLoad() async {
    Map<String, dynamic> myData = {"temp": "", "min": "", "cal": ""};
    Map<String, dynamic> myStatusDecode = {};
    final res = myhttp.Get(ipServer, "/cal");
    await res.then((value) {
      myData = jsonDecode(value.body);
    }).catchError((_) {});
    final res2 = myhttp.Get(ipServer, "/status");
    await res2.then((value) {
      myStatusDecode = jsonDecode(value.body);
    }).catchError((_) {});
  setState(() {
    myStatus = myStatusDecode;
    dataHead = myData;
  });
  }
  void onOnOff(){
    onoff = (onoff == "L1")?"L2":"L1";
    myhttp.Put(ipServer,onoff);
  }

  @override
  void dispose() {
    if (intervalId!.isActive) {
      intervalId!.cancel();
    }
    // TODO: implement dispose
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ipServer = Provider.of<MyProvider>(context, listen: false).ip;
    onLoad();
    intervalId = Timer.periodic(const Duration(seconds: 3), (_) {
      onLoad();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Image.asset(
                "assets/ispaIcon.png",
                height: 24,
              ),
            ),
            Row(
              children: [
                 Text(
                    "${myStatus["status"] ?? ""}", style: const TextStyle(fontSize: 14)),
                IconButton(
                    onPressed: onOnOff,
                    icon: const Icon(Icons.power_settings_new)),
                IconButton(
                    onPressed: () =>
                        Provider.of<MyProvider>(context, listen: false)
                            .ontabNavigate(5),
                    icon: const Icon(Icons.more_horiz))
              ],
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _boxHeaderData(dataHead["temp"]!, "°c", "temp"),
            _boxHeaderData(dataHead["min"]!, "Min", "User Time"),
            _boxHeaderData(dataHead["cal"]!, "Cal", "Calories\nBurned")
          ],
        ),
        if (widget.title != null)
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 24),
              child: Text(
                widget.title!,
                style: const TextStyle(fontWeight: FontWeight.w200),
              ),
            ),
          )
      ],
    );
  }

  Widget _boxHeaderData(
    String? t1,
    String t2,
    String t3,
  ) =>
      SizedBox(
        width: 80,
        height: 62,
        // color:Colors.blue,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                text: t1 ?? "0.0",
                style: const TextStyle(fontSize: 30),
                children: <TextSpan>[
                  TextSpan(
                      text: t2,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w100)),
                ],
              ),
            ),
            Text(
              t3,
              style: const TextStyle(fontSize: 8, fontWeight: FontWeight.w100),
            )
          ],
        ),
      );
}
