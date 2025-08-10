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
      final HomeData homeData = HomeData.fromJson(mapData);

      final Map<String, List<Items>> grouped = groupBy(
        homeData.items,
        (Items item) => item.category,
      );

      // sort items by title
      grouped.forEach((String key, List<Items> value) {
        value.sort((Items a, Items b) => a.title.compareTo(b.title));
      });

      // sort categories ascending and return a sorted map
      final List<MapEntry<String, List<Items>>> sortedEntries =
          grouped.entries.toList()..sort(
            (
              MapEntry<String, List<Items>> a,
              MapEntry<String, List<Items>> b,
            ) => a.key.compareTo(b.key),
          );

      return Map.fromEntries(sortedEntries);
    } catch (e) {
      throw Exception('failed to load ${e.toString()}');
    }
  }
}
