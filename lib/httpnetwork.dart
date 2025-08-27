import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
class HttpNetwork{
  const HttpNetwork();

  Future<http.Response> Get(String url,String endpoint)async{
    try{
      final response = await http.get(Uri.http(url,endpoint),
        headers: {'content-type': 'application/json'},
      ).timeout(const Duration(seconds: 5));
     return response;
    }catch(e){
      debugPrint(e.toString());
      rethrow;
    }
  }
  Future<http.Response> Post(String url,String endpoint,String json)async{
    try{
      // print("eeee ${Uri.http(url,endpoint)}");
      final response = await http.post(Uri.http(url,endpoint),
        headers: {'content-type': 'application/json'},
        body: json,
      ).timeout(const Duration(seconds: 10));
      return response;
    }catch(e){
      debugPrint(e.toString());
      rethrow;
    }
  }
  Future<http.Response> PutFav(String url,String endpoint,String mode)async {
    try {
      Map<String,String> sendData = {
        "mode":mode
      };
      final response = await http.put(Uri.http(url, endpoint),
          headers: {'content-type': 'application/json'},
          body:jsonEncode(sendData)).timeout(const Duration(seconds: 5));
      return response;
    } catch(e) {
      rethrow;
    }}
  Future<http.Response> Put(String url,String mode)async {
    try {
      Map<String,String> sendData = {
     "mode":mode
      };
      final response = await http.put(Uri.http(url, '/mode/1'),
          headers: {'content-type': 'application/json'},
          body:jsonEncode(sendData)).timeout(const Duration(seconds: 5));
      return response;
    } catch(e) {
      rethrow;
    }
  }
}