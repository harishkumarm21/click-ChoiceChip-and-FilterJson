import 'dart:convert';
import 'package:collection/collection.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../model/home_model.dart';

class HomeRepository extends GetxService {
  Future<Map<String, List<Items>>> loadData() async {
    try {
      String jsonString = await rootBundle.loadString('assets/json/list.json');
      final Map<String, dynamic> mapData = jsonDecode(jsonString);
      final homeData = HomeData.fromJson(mapData);

      final Map<String, List<Items>> grouped = groupBy(
        homeData.items,
            (Items item) => item.category,
      );

      // sort items by title
      grouped.forEach((key, value) {
        value.sort((a, b) => a.title.compareTo(b.title));
      });

      // sort categories ascending and return a sorted map
      final sortedEntries = grouped.entries.toList()
        ..sort((a, b) => a.key.compareTo(b.key));

      return Map.fromEntries(sortedEntries);
    } catch (e) {
      throw Exception('failed to load ${e.toString()}');
    }
  }
}
