import  'package:flutter/material.dart';
class AlertResponse  {
  Widget error(String text){
  return Container(
    width: 400,
    height:200,
    padding: const EdgeInsets.symmetric(vertical: 16.0,horizontal: 8.0),
    child: Column(
      children: [
        const Icon(Icons.close,color: Colors.redAccent,size: 56,),
        const SizedBox(height:24),
        const Text("ERROR",style: TextStyle(fontSize: 30),),
        Text(text,style: const TextStyle(fontSize: 12),)
      ],
    ),
  );
  }
  Widget success(String text){
    return Container(
      width: 400,
      height:200,
      padding: const EdgeInsets.symmetric(vertical: 16.0,horizontal: 8.0),
      child: Column(
        children: [
          const Icon(Icons.check_circle,color: Colors.greenAccent,size: 56,),
          const SizedBox(height:24),
          const Text("Success",style: TextStyle(fontSize: 30),),
          Text(text,style: const TextStyle(fontSize: 12),)
        ],
      ),
    );
  }

}
