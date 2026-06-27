import 'package:flutter/material.dart';
class AdditinalItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String data;
  const AdditinalItem({
    super.key,
    required this.icon,
    required this.label,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
           children: [
             Icon(
               icon,
               size: 32,
             ),
             SizedBox(height: 8.0,),
             Text(label),
             SizedBox(height: 8.0,),
             Text(data,
             style: TextStyle(
               fontWeight: FontWeight.bold,
             ),),
           ],
     
          );
          
          
          
  }
}


