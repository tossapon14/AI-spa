import 'package:ai_spa/Chromo.dart';
import 'package:ai_spa/Heaven.dart';
import 'package:ai_spa/Holistic.dart';
import 'package:ai_spa/Home.dart';
import 'package:ai_spa/MyISpa.dart';
import 'package:ai_spa/login.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'MyProvider.dart';
import 'scrollHideWidget.dart';

Future<void> main() async{
  runApp(
    ChangeNotifierProvider(
      create: (context) => MyProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.white,
          // ···
          brightness: Brightness.dark,
        ),

        textTheme: const TextTheme(
          displayLarge: TextStyle(
              fontSize: 72, color: Colors.white, fontWeight: FontWeight.w300),
          titleLarge: TextStyle(
              fontSize: 30,
              fontStyle: FontStyle.italic,
              color: Colors.white,
              fontWeight: FontWeight.w300),
          bodyMedium: TextStyle(
              fontSize: 14, color: Colors.white, fontWeight: FontWeight.w400),
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: ''),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final ScrollController controller = ScrollController();
  late final List<Widget> _choosePage =[
    const Home(),
    const MyISpa(),
    Chromo(controller:controller),
    Heaven(controller:controller),
    Holistic(controller:controller),
    const Login()
  ];
  @override
  void dispose() {
    controller.dispose();
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        extendBody: true,
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: ScrollToHideWidget(
          controller: controller,
          height: 60,
          child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              // Fixed
              backgroundColor: Colors.black,
              onTap: Provider.of<MyProvider>(context, listen: false).ontabNavigate,
              selectedItemColor: Colors.blue,
              unselectedItemColor: Colors.white38,
              currentIndex: Provider.of<MyProvider>(context, listen: false).currentPage%5,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              items: [
                BottomNavigationBarItem(
                  label: "",
                    activeIcon:ClipRect(child: Image.asset("assets/active1.png",height: 25,fit: BoxFit.fitHeight,)) ,
                    icon: Image.asset("assets/inactive1.png",height: 25,fit: BoxFit.fitHeight,)

                ),
                BottomNavigationBarItem(
                    label: "",
                    activeIcon:Image.asset("assets/active2.png",height: 25,fit: BoxFit.fitHeight) ,
                    icon: Image.asset("assets/inactive2.png",height: 25,fit: BoxFit.fitHeight,)
                ),
                BottomNavigationBarItem(
                    label: "",
                    activeIcon:Image.asset("assets/active3.png",height: 25,fit: BoxFit.fitHeight) ,
                    icon: Image.asset("assets/inactive3.png",height: 25,fit: BoxFit.fitHeight,)
                ),
                BottomNavigationBarItem(
                    label: "",
                    activeIcon:Image.asset("assets/active4.png",height: 25,fit: BoxFit.fitHeight) ,
                    icon: Image.asset("assets/inactive4.png",height: 25,fit: BoxFit.fitHeight,)
                ),
                BottomNavigationBarItem(
                    label: "",
                    activeIcon:Image.asset("assets/active5.png",height: 25,fit: BoxFit.fitHeight) ,
                    icon: Image.asset("assets/inactive5.png",height: 25,fit: BoxFit.fitHeight,)
                ),

              ]),
        ),
        body:_choosePage[Provider.of<MyProvider>(context, listen: true).currentPage]
    );
  }
}
