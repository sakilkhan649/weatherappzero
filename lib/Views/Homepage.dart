import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weatherappzero/Models/Weather_model.dart';
import 'package:weatherappzero/Servicess/Api_service.dart';
import 'package:weatherappzero/Views/Component/Hoursly_weather.dart';
import 'package:weatherappzero/Views/Component/SevenDay_weather.dart';
import 'package:weatherappzero/Views/Component/Today_weather.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  ApiService apiService = ApiService();
  final _texFieldController = TextEditingController();
  String searchText = "auto:ip";

  _showTextInputDialog(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Search Location"),
          content: TextField(
            controller: _texFieldController,
            decoration: InputDecoration(
              hintText: "Search by city,zip,late,lang ",
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (_texFieldController.text.isEmpty) {
                  return;
                }
                Navigator.pop(context, _texFieldController.text);
              },
              child: Text("Ok"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        toolbarHeight: 40,
        title: Text(
          "Weather App",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              _texFieldController.clear();
              String text = await _showTextInputDialog(context);
              setState(() {
                searchText = text;
              });
            },
            icon: Icon(Icons.search, color: Colors.white, size: 25),
          ),
          IconButton(
            onPressed: () {
              searchText = "auto:ip";
              setState(() {});
            },
            icon: Icon(Icons.my_location, color: Colors.white, size: 25),
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder(
          future: apiService.getweatherData(searchText),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              WeatherModel? weatherModel = snapshot.data;

              return SingleChildScrollView(
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      TodayWeather(weatherModel: weatherModel),

                      //SizedBox(height: 10),
                      Text(
                        "Weather by Hours",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),

                      // SizedBox(height: 10),
                      SizedBox(
                        height: 150,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: weatherModel
                              ?.forecast
                              ?.forecastday[0]
                              .hour
                              .length,
                          itemBuilder: (context, index) {
                            Hour? hour = weatherModel
                                ?.forecast
                                ?.forecastday[0]
                                .hour[index];

                            return HourslyWeather(hour: hour);
                          },
                        ),
                      ),

                      //SizedBox(height: 10),
                      Text(
                        "Next 7 days Weather",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),

                      // SizedBox(height: 10),
                      ListView.builder(
                        physics:
                            NeverScrollableScrollPhysics(), // Scroll conflict এড়াবে
                        shrinkWrap: true,
                        itemCount: weatherModel?.forecast?.forecastday.length,
                        itemBuilder: (context, index) {
                          ForecastDay? forecasetday =
                              weatherModel?.forecast?.forecastday[index];

                          return SevendayWeather(forecasetday: forecasetday);
                        },
                      ),
                    ],
                  ),
                ),
              );
            }
            if (snapshot.hasError) {
              return Center(child: Text("Erorr hase ouccurt"));
            }
            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
