import 'dart:convert';
import 'Meal.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class MenuViewModel{
  List<MealTable> menus = [];
  MealTable? todayMenu;
  List<MealTable> weeklyMenus = [];

  Future<void> fetchMenuData() async {
    print("fetchMenuData called!");
    DateTime now = DateTime.now();
    String todayStr = DateFormat('yyyy-MM-dd').format(now);

    final url = Uri.parse('https://woorymeal-api-server.fly.dev/menu');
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
