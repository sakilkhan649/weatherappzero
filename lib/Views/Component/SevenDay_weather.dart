import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../Models/Weather_model.dart';

class SevendayWeather extends StatelessWidget {
  final ForecastDay? forecasetday;

  SevendayWeather({super.key, this.forecasetday});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.symmetric(vertical: 8),
      margin: EdgeInsets.all(8),
      width: double.infinity,
      child: Row(
        children: [
          Image.network(
            forecasetday?.day.condition.icon.startsWith("http") == true
                ? forecasetday!.day.condition.icon
                : "https:${forecasetday?.day.condition.icon ?? ""}",
          ),

          Expanded(
            child: Text(
              DateFormat.yMMMEd().format(
                DateTime.parse(forecasetday?.date.toString() ?? ""),
              ),
              style: TextStyle(color: Colors.white),
            ),
          ),

          Expanded(
            child: Text(
              forecasetday?.day.condition.text.toString() ?? "",
              style: TextStyle(color: Colors.white),
            ),
          ),

          Expanded(
            child: Text(
              "^${forecasetday?.day.maxtempC.round()}/${forecasetday?.day.mintempC.round()}",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
