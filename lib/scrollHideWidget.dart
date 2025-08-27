import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
class ScrollToHideWidget extends StatefulWidget {
  final Widget child;
  final ScrollController controller;
  final Duration duration;
  final double height;
  const ScrollToHideWidget({super.key,required this.child,required this.controller,this.height = kBottomNavigationBarHeight ,this.duration=const Duration(milliseconds: 300)});

  @override
  State<ScrollToHideWidget> createState() => _ScrollToHideWidgetState();
}

class _ScrollToHideWidgetState extends State<ScrollToHideWidget> {
  bool isVisible =true;

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.controller.addListener(listen);
  }
  void listen(){
     final direction = widget.controller.position.userScrollDirection;
     if(direction == ScrollDirection.forward){
       show();
     }else if(direction == ScrollDirection.reverse){
       hide();
     }
  }
  void show(){
  if(!isVisible) setState(() =>isVisible = true);
  }
  void hide(){
    if(isVisible) setState(() =>isVisible = false);
  }

@override
  void dispose() {
  widget.controller.removeListener(listen);
    // TODO: implement dispose
    super.dispose();
  }


  @override
  Widget build(BuildContext context) => AnimatedContainer(
      duration: widget.duration,
      height:isVisible? widget.height:0,
      child: widget.child);
}
