import"package:flutter/material.dart";
class CardTarget extends StatefulWidget {
  const CardTarget({super.key});

  @override
  State<CardTarget> createState() => _CardTargetState();
}

class _CardTargetState extends State<CardTarget> {
  @override
  Widget build(BuildContext context) {
    return Align(
        alignment: Alignment.topCenter,
        child: Container(
          margin: const EdgeInsets.only(right: 16),
          padding: const EdgeInsets.symmetric(vertical: 6.0,horizontal: 0.0),
          width: 200,height: 150,
          decoration: BoxDecoration(
              border: Border.all(width:4,color: Colors.black),
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF111111),
                  Color(0xFF262626),
                ],
              )
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Text("Target Burn"),
              const SizedBox(height:20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 95,
                    child: Column(
                      children: [
                       const Icon(IconData(0xe356, fontFamily: 'MaterialIcons')),
                        RichText(
                          text: const TextSpan(
                            text: "200",
                            style: TextStyle(fontSize: 20),
                            children:  <TextSpan>[
                              TextSpan(text: "Cal.",style: TextStyle(fontSize: 10),),
                            ],
                          ),
                        ),
                        const Icon(IconData(0xe353, fontFamily: 'MaterialIcons')),
                      ]
                    ),
                  ),
                  SizedBox(
                    width: 95,
                    child: Column(
                        children: [
                          const Icon(IconData(0xe356, fontFamily: 'MaterialIcons')),
                          RichText(
                            text: const TextSpan(
                              text: "30",
                              style: TextStyle(fontSize: 20),
                              children:  <TextSpan>[
                                TextSpan(text: "Min.",style: TextStyle(fontSize: 10),),
                              ],
                            ),
                          ),
                          const Icon(IconData(0xe353, fontFamily: 'MaterialIcons')),
                        ]
                    ),
                  ),
                ],)
            ],
          ),
        ));
  }
}
