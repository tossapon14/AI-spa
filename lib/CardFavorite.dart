import 'package:flutter/material.dart';
class CardFavorite extends StatefulWidget {
  const CardFavorite({super.key});

  @override
  State<CardFavorite> createState() => _CardFavoriteState();
}

class _CardFavoriteState extends State<CardFavorite> {
  bool sw = false;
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text("Favorite"),
              const SizedBox(height:12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                SizedBox(
                  width: 95,
                  height: 120,
                  child: Column(
                    children: [
                      IconButton(
                          icon: Image.asset(sw?"assets/favorite.png":"assets/stanby.png",width: 40,), onPressed: () =>setState(() {
                            sw = !sw;
                          }),),
                      const Text("PARIS",style:TextStyle(fontSize: 12),)
                      ,const Text("HEAVEN ON \nEARTH",style:TextStyle(fontSize: 8),)

                    ],
                  ),
                ),
                SizedBox(
                  width: 95,
                  height: 120,
                  child: Column(
                    children: [
                      IconButton(
                        icon: Image.asset(sw?"assets/stanby.png":"assets/favorite.png",width: 40,), onPressed: () =>setState(() {
                        sw = !sw;
                      }),),
                      const Text("SLIMMING",style:TextStyle(fontSize: 12),)
                      ,const Text("CADIO",style:TextStyle(fontSize: 8),)
                    ],
                  ),
                )
              ],)
            ],
          ),
        ),
    ));
  }
}
