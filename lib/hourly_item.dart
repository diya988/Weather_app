// ignore_for_file: file_names

// ignore: unused_import
import 'package:flutter/material.dart';
class HourlyItem extends StatelessWidget {
  final String time;
  final String temp;
  final IconData icon;
  const HourlyItem({
    super.key, required this.time, required this.temp, required this.icon,
    
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:100,
      child: Card(
          elevation: 6.0,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(time,style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height:10.0),
                Icon(
                  icon,
                  size: 32.0,
                ),
                SizedBox(height: 10.0,),
                Text(temp),
              ],
            ),
          ),
        ),
    );
  
  }
}
