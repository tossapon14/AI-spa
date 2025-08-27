import 'dart:async';
import 'dart:convert';
import 'package:ai_spa/alertReaponse.dart';
import 'package:ai_spa/myPdf.dart';
import 'package:ai_spa/wifisettion.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'MyProvider.dart';
import 'httpnetwork.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextStyle _myStyle = const TextStyle(
      fontSize: 14, fontWeight: FontWeight.normal, color: Colors.white);
  final TextEditingController _textid = TextEditingController();
  final TextEditingController _pass = TextEditingController();
  int login = 0;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final myhttp = const HttpNetwork();
  String ipServer = "";
  String? loginError;
  String signPass = "";
  final List<TextEditingController> _control =[new TextEditingController(),new TextEditingController(),new TextEditingController(),new TextEditingController(),new TextEditingController()];
  final AlertResponse dialog = new AlertResponse();

  void onSubmit() {
    String jsonUser = jsonEncode({"user": _textid.text, "pass": _pass.text});
    Map myUserDecode = {};
    setState(() {
      loginError = null;
    });
    if (_textid.text == "admin" && _pass.text == "1234") {
      setState(() {
        login = 1;
      });
    } else {
      myhttp.Post(ipServer, "/user", jsonUser).then((value) {
        if (value.statusCode == 200) {
          myUserDecode = jsonDecode(value.body);
          Provider.of<MyProvider>(context, listen: false).name =
              myUserDecode["username"];
          List<Map> faverite = [];
          myUserDecode["fav"].forEach((k, v) => {faverite.add(v)});
          Provider.of<MyProvider>(context, listen: false).favorite = faverite;
          Provider.of<MyProvider>(context, listen: false).login = true;
          setState(() {
            login = 1;
          });
        } else if (value.statusCode == 404) {
          setState(() {
            loginError = "username or password incorrect";
          });
        }
      }).catchError((er) {
        debugPrint(er.toString());
        setState(() {
          loginError = "disconnected server";
        });
      });
    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ipServer = Provider.of<MyProvider>(context, listen: false).ip;
    if (Provider.of<MyProvider>(context, listen: false).login) {
      login = 1;
    }
  }
  void clearTextEdid(){
    for (var ele in _control) {
      ele.clear();
    }
  }
  @override
  void dispose() {
    // TODO: implement dispose
    for (var ele in _control) {
      ele.dispose();
    }
    _textid.dispose();
    _pass.dispose();
    super.dispose();
  }
  Future<int> postSignUp () async {
    try{
      Map signUpValue ={"username":_control[0].text,"password":_control[1].text,"email":_control[3].text,"weight":_control[4].text};
      final res = await myhttp.Post(ipServer, "/sign-up",jsonEncode(signUpValue)).timeout(const Duration(seconds: 5));
      print(res.statusCode);
      if(res.statusCode ==200){
        return 200;
      } else{
        throw("404");
      }

    }on TimeoutException{
      throw("Timeout");
    }
    catch(err){
      rethrow;
    }
  }

  Future alertResponse(BuildContext context){
    bool err = false;
    return showDialog(context: context, builder: (context){
      return Dialog(
        backgroundColor: Colors.black87,
        child: FutureBuilder(
        future:postSignUp(),
        builder: (context,snapshot){
          if(snapshot.hasError){
            return dialog.error(snapshot.error.toString());
          }
          else if(snapshot.data==200){
            err =true;
            return dialog.success("Welcome to ISPA");
          }
          else{
          return  const SizedBox(
            height: 80,
            width: 300,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(
                    width: 30.0,
                  ),
                  Text(
                    "กำลังส่งข้อมูล",
                    style: TextStyle(
                        fontSize: 20.0, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
          );
          }
        },
      ),);
    }).then((_) {
      if(err){
        clearTextEdid();
        setState(() {
          login=0;
        });
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height + 150,
        decoration: const BoxDecoration(
            gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF163a5c),
            Colors.black,
          ],
        )),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 0),
          child: Column(children: [
            Image.asset("assets/aispa.png"),
            Builder(builder: (context) {
              if (login == 1) {
                // list data
                return Container(
                    margin: const EdgeInsets.only(top: 30),
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                    ),
                    width: MediaQuery.of(context).size.width,
                    height: 460,
                    child: Column(children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        height: 60,
                        width: double.infinity,
                        color: const Color(0xFF262121),
                        alignment: Alignment.center,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text("language",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w300)),
                              SizedBox(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    const Text(
                                      'Eng',
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    IconButton(
                                        onPressed: () => setState(() {
                                              login = 0;
                                            }),
                                        icon: const Icon(IconData(0xf13d,
                                            fontFamily: 'MaterialIcons')))
                                  ],
                                ),
                              ),
                            ]),
                      ),
                      const SizedBox(height: 4),
                      Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          height: 60,
                          width: double.infinity,
                          color: const Color(0xFF262121),
                          alignment: Alignment.centerLeft,
                          child: const Text("User menu data",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w300))),
                      const SizedBox(height: 4),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const MyPdf()),
                          );
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            height: 60,
                            width: double.infinity,
                            color: const Color(0xFF262121),
                            alignment: Alignment.centerLeft,
                            child: const Text("User guide",
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w300))),
                      ),
                      const SizedBox(height: 4),
                      Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          height: 60,
                          width: double.infinity,
                          color: const Color(0xFF262121),
                          alignment: Alignment.centerLeft,
                          child: const Text("Spa calendar",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w300))),
                      const SizedBox(height: 4),
                      Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          height: 60,
                          width: double.infinity,
                          color: const Color(0xFF262121),
                          alignment: Alignment.centerLeft,
                          child: const Text("Help",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w300))),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const WifiSetting()),
                          );
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            height: 60,
                            width: double.infinity,
                            color: const Color(0xFF262121),
                            alignment: Alignment.centerLeft,
                            child: const Text("Systems analysis",
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w300))),
                      ),
                      const SizedBox(height: 4),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey,
                              foregroundColor: Colors.white),
                          onPressed: () {
                            Provider.of<MyProvider>(context, listen: false)
                                .login = false;
                            Provider.of<MyProvider>(context, listen: false)
                                .name = "";
                            setState(() {
                              login = 0;
                            });
                          },
                          child: const Text(
                            'log out',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w300),
                          )),
                    ]));
              }
              if (login == 2) {
                // sign up
                return Container(
                    margin: const EdgeInsets.only(top: 30),
                    padding:
                        const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    width: 300,
                    height: 580,
                    decoration: BoxDecoration(
                        color: const Color(0x49FFFFFF),
                        border: Border.all(
                          color: Colors.white70,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                            onPressed: () {
                              for (var element in _control) {
                                element.clear();
                              }
                              setState(() {
                                  login = 0;
                                });},
                            icon: const Icon(Icons.close)),
                      ),
                      const Text("Sign up", style: TextStyle(fontSize: 24)),
                      Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("user name",
                                style: TextStyle(fontSize: 12)),
                            Container(
                              height: 60,
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: TextFormField(
                                controller: _control[0],
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color: Colors.white), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(15.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color:
                                            Color(0xFF00FFFF)), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                ),
                                validator: (value) {
                                  if (value != '') {
                                    return null;
                                  } else
                                    return "input your name";
                                },
                              ),
                            ),
                            const Text("Password",
                                style: TextStyle(fontSize: 12)),
                            Container(
                              height: 60,
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: TextFormField(
                                controller: _control[1],
                                obscureText: true,
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color: Colors.white), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(15.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color:
                                            Color(0xFF00FFFF)), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                ),
                                validator: (value) {
                                  if (value != '') {
                                    signPass = value ?? "";
                                    return null;
                                  } else
                                    return "input password";
                                },
                              ),
                            ),
                            const Text("Confirm Password",
                                style: TextStyle(fontSize: 12)),
                            Container(
                              height: 60,
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: TextFormField(
                                controller: _control[2],
                                obscureText: true,
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color: Colors.white), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(15.0),
                                  ),
                                  // errorText: "password not match",
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color:
                                            Color(0xFF00FFFF)), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                ),
                                validator: (value) {
                                  if (value != '') {
                                    if (value != signPass) {
                                      return "password not match";
                                    }
                                    return null;
                                  } else
                                    return "input password";
                                },
                              ),
                            ),
                            const Text("Email", style: TextStyle(fontSize: 12)),
                            Container(
                              height: 60,
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: TextFormField(
                                controller: _control[3],
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color: Colors.white), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(15.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color:
                                            Color(0xFF00FFFF)), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                ),

                                validator: (value) {
                                  if (value != '') {
                                    return null;
                                  } else
                                    return "input Email";
                                },
                              ),
                            ),
                            const Text("Weight",
                                style: TextStyle(fontSize: 12)),
                            Container(
                              height: 60,
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: TextFormField(
                                controller: _control[4],
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color: Colors.white), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(15.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3,
                                        color:
                                            Color(0xFF00FFFF)), //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                ),
                                validator: (value) {
                                  if (value != '') {
                                    return null;
                                  } else
                                    return "input your weight";
                                },
                              ),
                            ),
                            Align(
                              alignment: Alignment.center,
                              child: ElevatedButton(
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      alertResponse(context);
                                    }
                                  },
                                  child: const Text("create an account")),
                            ),
                            const SizedBox(height: 20)
                          ],
                        ),
                      ),
                    ]));
              } else {
                return Container(
                  margin: const EdgeInsets.only(top: 30),
                  padding:
                      const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
                  width: 300,
                  height: 400,
                  decoration: BoxDecoration(
                      color: const Color(0x49FFFFFF),
                      border: Border.all(
                        color: Colors.white70,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      TextFormField(
                        controller: _textid,
                        decoration: const InputDecoration(
                          labelText: 'Username',
                          border: OutlineInputBorder(),
                          filled: true,
                          prefixIcon: Icon(
                            Icons.person,
                            color: Colors.white,
                          ),
                          hintStyle:
                              TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ),
                      const SizedBox(height: 24.0),

                      TextFormField(
                        controller: _pass,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                          filled: true,
                          prefixIcon: Icon(
                            Icons.password,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      if (loginError != null)
                        Text(
                          loginError!,
                          style:
                              const TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      const SizedBox(height: 12.0),
                      TextButton(
                          onPressed: () {},
                          child: const Text("Forget password?")),
                      TextButton(
                          onPressed: () => setState(() {
                                login = 2;
                              }),
                          child: const Text("Don't have account?")),
                      // const SizedBox(height: 16.0),
                      ElevatedButton(
                          onPressed: onSubmit, child: const Text("SignIn")),
                      // const SizedBox(height: 8.0),
                      ElevatedButton(
                          onPressed: () {
                            Provider.of<MyProvider>(context, listen: false)
                                .name = "ispa";
                            setState(() {
                              login = 1;
                            });
                          },
                          child: const Text("Use by don't Login"))
                    ],
                  ),
                );
              }
            })
          ]),
        ),
      ),
    );
  }
}
