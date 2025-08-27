import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
class MyPdf extends StatefulWidget {
  const MyPdf({super.key});

  @override
  State<MyPdf> createState() => _MyPdfState();
}

class _MyPdfState extends State<MyPdf>with WidgetsBindingObserver {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(
     title:  const Text("user gruid"),
      ),
      body: SfPdfViewer.asset("assets/userguide.pdf")
    );
  }
}
