import 'package:ai_spa/ModeFavorite.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'MyProvider.dart';
class CardMode extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final int tab;
  const CardMode({super.key, required this.title,required this.subtitle, required this.image, required this.tab});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: InkWell(
        onTap: (){
          if(tab==10){
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const ModeFaverite(),
              ),
            );
          }else{
          Provider.of<MyProvider>(context, listen: false).ontabNavigate(tab);}},
        child: Container(
          margin: const EdgeInsets.only(right: 16),
          padding: const EdgeInsets.all(14.0),
          width: 150,height: 150,
          decoration: BoxDecoration(
            borderRadius:BorderRadius.circular(5) ,
            image: DecorationImage(image:AssetImage(
             image,
            ), fit: BoxFit.cover),
          ),
          child: Stack(
            children: [
              RichText(
                text: TextSpan(
                  text: title,
                  style: DefaultTextStyle.of(context).style,
                  children:  <TextSpan>[
                    TextSpan(text: "\n$subtitle",style: const TextStyle(fontSize: 12),),
                  ],
                ),
              ),
              Positioned(
                  top: 40,
                  left: 0,
                  child: Image.asset("assets/circle_play.png",width: 40,))
            ],
          ),
        ),
      ),
    );
  }
}
