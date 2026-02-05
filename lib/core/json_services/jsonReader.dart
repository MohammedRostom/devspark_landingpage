import 'dart:convert';
// import 'package:devspark_landingpage/core/assets.dart';
import 'package:devspark_landingpage/core/assets.dart';
import 'package:flutter/services.dart';

class JsonReader {
  Future<dynamic> loadJsonData() async {
    try {
      final String response = await rootBundle.loadString(Assets.jsonPath);
      final data = json.decode(response)["data"];
      return data;
    } catch (e, st) {
      print('Error loading JSON: $e\n$st');
      return null;
    }
  }
}
