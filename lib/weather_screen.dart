// ignore_for_file: unused_import

import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:weather/Hourly_Item.dart';
import 'package:weather/additional_info.dart';
import 'package:http/http.dart' as http;
import 'package:weather/secrets.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  
  late Future<Map<String,dynamic>>weather;
  Future <Map<String,dynamic>>getCurrent() async{
    try{
      
    String cityName='London,uk';
      final res = await http.get(
          Uri.parse(
            'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=$openAPIkey',
          ),
      );
     final data=jsonDecode(res.body);
     if(data['cod']!="200"){
      throw "An unexpected error occured";
     }
     return data;
    
    
     
  }
  catch(e){
    throw e.toString();
  }
  
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
          title: const Text('weather app',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          ),
          backgroundColor: Colors.black,
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  weather=getCurrent();
                });
              },
               icon: Icon(Icons.refresh)
              )
          ],
      ),
      body: FutureBuilder(
        future: getCurrent(),
        builder: (context, asyncSnapshot) {
          if(asyncSnapshot.connectionState==ConnectionState.waiting){
            return const Center(child:  CircularProgressIndicator.adaptive());
          }
          if(asyncSnapshot.hasError){
            return Center(child: Text(asyncSnapshot.error.toString()));
          }
          final data = asyncSnapshot.data!;
          final currentTenp=data["list"][0]["main"]["temp"];
          final currentSky=data["list"][0]['weather'][0]['main'];
          final currentPressure=data['list'][0]['main']['pressure'];
          final currentHumidity=data['list'][0]['main']['humidity'];
          final currentWind=data['list'][0]['wind']['speed'];
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                      width:double.infinity,
                  child: Card(
                    elevation: 10.0,
                   shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                   ),
                    child:ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX:10,
                          sigmaY: 10,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Text('$currentTenp K',
                              style: TextStyle(
                                fontSize: 32.0,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              ),
                              const SizedBox(height: 10.0,),
                              Icon(
                              currentSky == 'Rain' ? Icons.water_drop :
                              currentSky == 'Clouds' ? Icons.cloud :
                              Icons.sunny,

                                size:64,
                              ),
                              const SizedBox(height: 10.0,),
                              Text(currentSky,
                              style:TextStyle(
                                  fontSize: 16.0,
                              ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height:20),
                  const Text('Weather Forecast',
                   style: TextStyle(
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                   ),
                   ),
                const SizedBox(height:10),
                
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 38,
                    itemBuilder:(context,index){
                      final time=DateTime.parse(data['list'][index+1]['dt_txt'].toString());
                      return HourlyItem(
                        time:DateFormat.Hm().format(time),
                              icon:data['list'][index+1]['weather'][0]['main'] == 'Rain' ? Icons.water_drop :
                                data['list'][index+1]['weather'][0]['main']  == 'Clouds' ? Icons.cloud :
                                Icons.sunny,
                              temp:data['list'][index+1]['main']['temp'].toString(),
                      );
                    } 
                    ),
                ),
                const SizedBox(height:20),
                const Text('Additional Information',
                   style: TextStyle(
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                   ),
                   ),
                   const SizedBox(height: 10.0,),
                   Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [AdditinalItem(
                        icon: Icons.water_drop,
                        label: 'Humidity',
                        data:currentHumidity.toString(),
                      ),
                      AdditinalItem(
                        icon: Icons.air,
                        label: 'wind speed',
                        data:currentWind.toString(),
                      ),
                      AdditinalItem(
                        icon: Icons.beach_access,
                        label: 'Pressure',
                        data:currentPressure.toString(),
                      ),
                      ],
                     ),
                     
                   ),
              ],
            ),
          );
        }
      ) ,
    );
  }
}

