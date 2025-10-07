import 'package:flutter/material.dart';

class UIHelper{
  static InputDecoration getInputDecoration({required String labelTxt,required String hintTxt,required IconData icon}){
return InputDecoration(
  labelText: labelTxt,
  hintText: hintTxt,
  prefixIcon: Icon(icon),
  border: OutlineInputBorder(),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: Colors.pinkAccent),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: Colors.purple),
  ),
);
  }
}