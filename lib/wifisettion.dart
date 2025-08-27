import "package:flutter/material.dart";
import 'package:provider/provider.dart';

import 'MyProvider.dart';

class WifiSetting extends StatefulWidget {
  const WifiSetting({Key? key}) : super(key: key);

  @override
  State<WifiSetting> createState() => _WifiSettingState();
}

class _WifiSettingState extends State<WifiSetting> {
  final _formKey = GlobalKey<FormState>();
  String ipServer ="";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ipServer = Provider.of<MyProvider>(context, listen: false).ip ;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:   AppBar(
        actions: [Padding(
          padding:const EdgeInsets.fromLTRB(8.0, 10.0, 16.0, 5.0),
          child: Image.asset("assets/aispa.png",fit:BoxFit.fitHeight),)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                const Text("IP Server",style: TextStyle(fontSize: 15.0) ),
                Container(
                    margin: const EdgeInsets.only(left:10.0),
                    padding: const EdgeInsets.all(5.0),
                    decoration:BoxDecoration(
                      color:Colors.grey,
                      border: Border.all(
                        width: 1, //                   <--- border width here
                      ),
                    ),
                    child: Text(ipServer,style: const TextStyle(fontSize: 16.0,color: Colors.white),))
              ],
            ),
            const SizedBox(
              height:20.0,
            ),
            Form(
              key:_formKey,
              child: Column(
                children: [
                  TextFormField(
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(8.0),
                      icon: const Icon(Icons.wifi_lock),
                      labelText: "ex 192.168.1.23:5000",
                      labelStyle: const TextStyle(color: Colors.purple),
                      filled: true,
                      fillColor: Colors.grey[300],
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      ),
                      focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.grey
                          )
                      ),
                    ),
                    validator: (value) {
                      // print(value!.split(":").length);
                      try{
                        if (value == null || value.isEmpty) {
                          return 'ไม่มีข้อความ';
                        } else if(value.split(".").length !=4) return "ต้องเป็นเลข ip address";
                        else if(value.split(":").length !=2) return "ต้องมีเลข port";
                        return null;

                      }catch(_){
                        return "รูปแบบข้อความไม่ถูกต้อง";
                      }

                    },
                    onSaved: (value) async{
                      Provider.of<MyProvider>(context, listen: false).ip =value!;
                           setState(() {
                             ipServer = value;
                           });
                    },
                  ),const SizedBox(height: 10.0,),
                  ButtonBar(
                    children: [
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor:Colors.grey,
                              foregroundColor: Colors.white
                          ),
                          onPressed: (){
                            if (_formKey.currentState!.validate()) {
                              _formKey.currentState!.save();
                              _formKey.currentState!.reset();
                            }

                          }, child: const Text('ยืนยัน')),
                      OutlinedButton(
                          style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.purple
                          ),
                          onPressed: (){
                            Navigator.of(context).pop();
                          }, child: const Text('ย้อนกลับ'))
                    ],
                  )
                ],
              ),

            ),
          ],
        ),
      ),
    );
  }
}
