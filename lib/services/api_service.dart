import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:uts_1003/models/model_foods.dart';


class ApiService {
  static const String urlFoods =
      "https://www.themealdb.com/api/json/v1/1/filter.php?c=Seafood";

  static Future<ModelFood> fetchDataFoods() async {
    final response = await http.get(Uri.parse(urlFoods));

    if (response.statusCode == 200) {
      return modelFoodFromJson(response.body);

    }else {
      throw Exception("Gagal mengambil data");
    }
  }
}