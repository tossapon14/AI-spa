import 'package:flutter/material.dart';
class MyPainter extends CustomPainter {
  // The color of the heart

  MyPainter();
  double lerp(double A,double B,double C){
    return  A+(B-A)*C;
  }

  @override
  void paint(Canvas canvas, Size size) {
    // The body of the heart
    final Paint dot = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // The border of the heart
    const H = TextSpan(
      text: "H",
      style:  TextStyle(fontSize: 20)
    );
    final Hpainter = TextPainter(text: H,
      textDirection: TextDirection.ltr,);
    Hpainter.layout();
    Hpainter.paint(canvas, const Offset(0, 0));
    const C = TextSpan(
        text: "C",
        style:  TextStyle(fontSize: 20)
    );
    final Cpainter = TextPainter(text: C,
      textDirection: TextDirection.ltr,);
    Cpainter.layout();
    Cpainter.paint(canvas, Offset(size.width-10, 0));
    for(int i=0;i<10;i++){
      canvas.drawCircle(Offset(lerp(30, size.width-30, i/9), 12), 2, dot);
    }
    // canvas.drawCircle(const Offset(0, 0), Math.pi*2, dot);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return false;
  }
}