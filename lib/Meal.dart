class MealTable {
  final String? date;
  final int? id;
  final Meals? meals;
  final List<String>? order;

  MealTable({
    this.date,
    this.id,
    this.meals,
    this.order,
  });

  factory MealTable.fromJson(Map<String, dynamic> json) {
    return MealTable(
      date: json['date'] as String?,
      id: json['id'] as int?,
      meals: Meals.fromJson(json['meals']) as Meals?,
      order: List<String>.from(json['order']) as List<String>?,
    );
  }
}

class Meals {
  final Meal lunch;
  final Meal dinner;

  Meals({
    required this.lunch,
    required this.dinner,
  });

  Meals.empty()
      :
        lunch = Meal.empty(),
        dinner = Meal.empty();

  factory Meals.fromJson(Map<String, dynamic> json) {
    return Meals(
      lunch: Meal.fromJson(json['lunch']),
      dinner: Meal.fromJson(json['dinner']),
    );
  }
}

class Meal {
  final List<String> dishes;
  final String kimchi;
  final List<String> plusCorner;
  final List<String> rice;
  late final String soup;

  Meal({
    required this.dishes,
    required this.kimchi,
    required this.plusCorner,
    required this.rice,
    required this.soup,
  });

  Meal.empty()
      : rice = ["정보없음", "정보없음"],
        soup = "정보없음",
        dishes = ["정보없음", "정보없음", "정보없음"],
        kimchi = "정보없음",
        plusCorner = ["정보없음"];

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      dishes: List<String>.from(json['dishes']),
      kimchi: json['kimchi'],
      plusCorner: List<String>.from(json['plus_corner']),
      rice: List<String>.from(json['rice']),
      soup: json['soup'],
    );
  }

}
