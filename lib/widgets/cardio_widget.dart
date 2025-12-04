import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CardioWidget extends StatelessWidget {
  final IconData icon;
   CardioWidget({
  super.key,
  required this.icon,
   });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30,
      child: Icon(icon,color: Colors.blue, size: 40,),
      //backgroundColor: Colors.blue,
    );
  }
}
