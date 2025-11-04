import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weatherappzero/Models/Weather_model.dart';

class HourslyWeather extends StatelessWidget {
  final Hour? hour;

  HourslyWeather({super.key, this.hour});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(8),
      width: 120,
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  hour?.tempC.round().toString() ?? "",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Text("o", style: TextStyle(color: Colors.white)),
            ],
          ),

          Container(
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.teal,
            ),
            child: Image.network(
              hour?.condition.icon.startsWith("http") == true
                  ? hour!.condition.icon
                  : "https:${hour?.condition.icon ?? ""}",
            ),
          ),

          Text(
            DateFormat.j().format(DateTime.parse(hour?.time.toString() ?? "")),
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
