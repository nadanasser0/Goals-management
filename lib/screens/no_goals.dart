import 'package:depi_flutter_app/core/colors.dart';
import 'package:flutter/material.dart';

class NoGoals extends StatelessWidget {
  const NoGoals({super.key});

  @override
  Widget build(BuildContext context) {
    return       Center (
            
            child :
          Column(children: [
            SizedBox(height: 150,),
          CircleAvatar(
            radius: 70,
            backgroundColor: My_Colors.mainColor50,
            child: Icon(Icons.flag_outlined, size: 70, color: My_Colors.mainColor400,),
          ),
   SizedBox(height: 15,),
          Text("No Goals Yet", style: TextStyle(
           fontSize: 24,fontWeight: FontWeight.bold,
           color: My_Colors.greyColor600,))
          ,SizedBox(height: 15,),
           Text("Tap the + button to add your first goal", style: TextStyle(
           fontSize: 14,
           color: My_Colors.greyColor600,))
           ]),
           );
  }
}