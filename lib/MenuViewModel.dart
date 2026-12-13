import 'dart:convert';
import 'Meal.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class MenuViewModel{
  static const _appConfig = MethodChannel('com.DevHyun.woorymeal/config');

  List<MealTable> menus = [];
  MealTable? todayMenu;
  List<MealTable> weeklyMenus = [];

  Future<void> fetchMenuData() async {
    print("fetchMenuData called!");
    DateTime now = DateTime.now();
    String todayStr = DateFormat('yyyy-MM-dd').format(now);

    const endpointOverride = String.fromEnvironment('MEAL_API_URL');
    final endpoint = endpointOverride.isNotEmpty
        ? endpointOverride
        : await _appConfig.invokeMethod<String>('getMealApiUrl');
    final url = Uri.tryParse(endpoint ?? '');
    if (url == null ||
        url.host.isEmpty ||
        (url.scheme != 'https' && url.scheme != 'http')) {
      throw StateError(
        'Set MEAL_API_URL to a full HTTP or HTTPS URL in meal-api.local.json.',
      );
    }
    final response = await http.get(url);

    if (response.statusCode == 200) {
      //final data = json.decode(response.body);
      menus = [];
      todayMenu = null;
      weeklyMenus = [];

      List<dynamic> decoded = json.decode(response.body);
      List<MealTable> mealTable = decoded.map((e) => MealTable.fromJson(e)).toList();
      menus = mealTable;

      print('fetch complete');
      for(var menu in menus){
        final dateStr = menu.date;
        if(dateStr == null){ continue; }

        final date = DateTime.tryParse(dateStr);
        if(date == null ){ continue; }

        if (dateStr == todayStr){
          todayMenu = menu;
        }else if(date.isAfter(now)){
          weeklyMenus.add(menu);
        }
      }
    } else {
      print('fetch fail!');
      print('error: ${response.statusCode}');
    }
  }
}
