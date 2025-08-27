import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DialogFav extends StatelessWidget {
  const DialogFav({super.key,required this.favorite,required this.sendFavorite });
  final Map<String,dynamic> favorite;
  final Function sendFavorite;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child:Container(
        height: 200,
        width:350,
        decoration:  BoxDecoration(
            image: DecorationImage(
                image: AssetImage(favorite["image"]!), fit: BoxFit.cover) ),

        child: Column(
          children: [
            Container(
            width:350,
            height: 120,
            padding: const EdgeInsets.only(left: 12.0,right: 12.0),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(28),

              ),
              gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    const Color(0xFF163a5c).withOpacity(0.1),
                    Colors.black.withOpacity(0.8),
                  ],
                  stops: [0.1,0.7]
              ),
            ),
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(text: TextSpan(
                  style: const TextStyle(fontSize: 30,fontWeight: FontWeight.w200),
                    text:  favorite['number'],
                    children: [TextSpan(
                      style: const TextStyle(fontSize: 16),
                        text: favorite['name'])])),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.cyanAccent),
                    onPressed: ()=>sendFavorite(favorite["index"]), child: const Text("Favorite",style: TextStyle(color:Colors.black),)),
              ],
            ),
                  ),
          ],
        ),

      ),
    );
  }
}
