import 'package:flutter/material.dart';

class MyProvider extends ChangeNotifier {
  int _currentPage = 5;
  int get currentPage => _currentPage;
  String _ip = "192.168.54.154:5000";
  // String _ip = "tossapon-tunnel.onrender.com";
  String get ip => _ip;
  String _name = "";
  String get name => _name;
  List<Map> _favorite = [];
  List<Map> get favorite => _favorite;
  bool _login = false;
  bool get login => _login;

  void ontabNavigate(int index) {
    if (_name.isNotEmpty) {
      _currentPage = index;
      notifyListeners();
    }
  }

  set login(bool l) {
    _login = l;
  }

  // void useBYDontLogin(){
  //   _name ="ispa";
  //   _currentPage = 0;
  //   notifyListeners();
  // }
  set ip(String i) {
    _ip = i;
  }

  set name(String n) {
    _name = n;
  }

  set favorite(List<Map> n) {
    _favorite = n;
  }
}
