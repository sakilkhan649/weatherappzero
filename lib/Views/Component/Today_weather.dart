import 'package:flutter/material.dart';
import 'package:flutter_weather_bg_null_safety/bg/weather_bg.dart';
import 'package:flutter_weather_bg_null_safety/flutter_weather_bg.dart';
import 'package:intl/intl.dart';
import 'package:weatherappzero/Models/Weather_model.dart';

class TodayWeather extends StatelessWidget {
  final WeatherModel? weatherModel;
  TodayWeather({super.key, this.weatherModel});

  WeatherType getWeatherType(Current? current) {
    if (current?.isDay == 1) {
      if (current?.condition.text == "Sunny") {
        return WeatherType.sunny;
      } else if (current?.condition.text == "OverCast") {
        return WeatherType.overcast;
      } else if (current?.condition.text == "Partly Cloudy") {
        return WeatherType.cloudy;
      } else if (current?.condition.text == "Cloudy") {
        return WeatherType.cloudy;
      } else if (current?.condition.text == "Mist") {
        return WeatherType.lightSnow;
      } else if (current!.condition.text.contains("Thunder")) {
        return WeatherType.thunder;
      } else if (current.condition.text.contains("rain")) {
        return WeatherType.heavyRainy;
      } else if (current.condition.text.contains("shower")) {
        return WeatherType.middleSnow;
      } else if (current.condition.text == "Clear") {
        return WeatherType.sunny;
      }
    } else {
      if (current?.condition.text == "Sunny") {
        return WeatherType.sunny;
      } else if (current?.condition.text == "OverCast") {
        return WeatherType.overcast;
      } else if (current?.condition.text == "Partly Cloudy") {
        return WeatherType.cloudyNight;
      } else if (current?.condition.text == "Cloudy") {
        return WeatherType.cloudyNight;
      } else if (current?.condition.text == "Mist") {
        return WeatherType.lightSnow;
      } else if (current!.condition.text.contains("Thunder")) {
        return WeatherType.thunder;
      } else if (current.condition.text.contains("rain")) {
        return WeatherType.heavyRainy;
      } else if (current.condition.text.contains("shower")) {
        return WeatherType.middleSnow;
      } else if (current.condition.text == "Clear") {
        return WeatherType.sunnyNight;
      }
    }

    return WeatherType.thunder;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        WeatherBg(
          weatherType: getWeatherType(weatherModel?.current),
          width: MediaQuery.of(context).size.width,
          height: 290,
        ),

        SizedBox(
          height: 290,
          width: double.infinity,
          child: Column(
            children: [
              Container(
                //oneContainer Location
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  //oneColumn Location
                  children: [
                    Text(
                      weatherModel?.location.name ?? "",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      DateFormat.yMMMMEEEEd().format(
                        DateTime.parse(
                          weatherModel?.current.lastUpdated.toString() ?? "",
                        ),
                      ),
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ), //oneColumn Location
              ), //oneContainer Location

              Row(
                children: [
                  SizedBox(width: 10),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white10,
                    ),
                    child: Image.network(
                      weatherModel?.current.condition.icon.startsWith("http") ==
                              true
                          ? weatherModel!.current.condition.icon
                          : "https:${weatherModel?.current.condition.icon ?? ""}",
                    ),
                  ),

                  Spacer(),

                  Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2.0),
                            child: Text(
                              weatherModel?.current.tempC.round().toString() ??
                                  "",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.pink,
                                fontSize: 60,
                              ),
                            ),
                          ),
                          Text(
                            "o",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.pink,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        weatherModel?.current.condition.text ?? "",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10),
                ],
              ), //icon  Row

              Container(
                margin: EdgeInsets.all(8),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              "Feels Like",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                              ),
                            ),

                            Text(
                              weatherModel?.current.feelslikeC
                                      .round()
                                      .toString() ??
                                  "",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            Text(
                              "Wind",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                              ),
                            ),

                            Text(
                              "${weatherModel?.current.windKph.round()} km/h",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              "Humidity",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                              ),
                            ),

                            Text(
                              "${weatherModel?.current.humidity}%",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            Text(
                              "Visibility",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                              ),
                            ),

                            Text(
                              "${weatherModel?.current.visKm.round()} km",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ), //Text Like Container
            ],
          ),
        ),
      ],
    );
  }
}
