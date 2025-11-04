import 'dart:convert';

import 'package:http/http.dart';
import 'package:weatherappzero/Constants/Constant.dart';
import 'package:weatherappzero/Models/Weather_model.dart';

class ApiService {
  Future<WeatherModel> getweatherData(String searchText) async {
    String url = "$baseurl&q=$searchText&days=7";

    try {
      Response response = await get(Uri.parse(url));

      if (response.statusCode == 200) {
        Map<String, dynamic> json = jsonDecode(response.body);

        WeatherModel weatherModel = WeatherModel.fromJson(json);

        return weatherModel;
      } else {
        throw ("no data found");
      }
    } catch (e) {
      print(e.toString());

      throw e.toString();
    }
  }
}
