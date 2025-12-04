import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class ImageWidget extends StatelessWidget {
  final Image imageUrl;
  final IconData icon;
  final String num;
  final Color couleur;
  final Color couleur1;
  final String title;

   ImageWidget({
     super.key,
     required this.imageUrl,
     required this.icon,
     required this.num,
     required this.couleur,
     required this.couleur1,
     required this.title,
   });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: 150,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: imageUrl ,
                ),
              ),
              Positioned(
                  bottom: 10,
                  right: 2,
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: couleur,
                    ),

                    child: Row(
                      children: [
                        Icon(icon , color: couleur1, size: 14,),
                        SizedBox(width: 5,),
                        Text(num,style: TextStyle(fontSize: 10),),
                      ],
                    ),
                  ),
              ),
            ],
          ),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
