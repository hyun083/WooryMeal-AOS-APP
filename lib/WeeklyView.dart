import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'Meal.dart';

class WeeklyView extends StatelessWidget{
  final List<MealTable> weeklyMenus;
  final EdgeInsetsGeometry padding;
  final double spacing;
  final TextStyle? textStyle;

  const WeeklyView({
    super.key,
    this.padding = const EdgeInsets.all(10.0),
    this.spacing = 8.0,
    this.textStyle,
    required this.weeklyMenus,
  });

  Widget build(BuildContext context) {
    final defaultStyle = textStyle ?? const TextStyle(fontSize: 16);
    return SingleChildScrollView(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < weeklyMenus.length; i++)
            Padding(
                padding: EdgeInsets.only(
                  bottom: i == weeklyMenus.length - 1 ? 0 : spacing,
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _MealTableCard(mealTable: weeklyMenus[i], textStyle: defaultStyle),
                    ]
                )
            ),
        ],
      ),
    );
  }
}

class _MealTableCard extends StatelessWidget {
  final MealTable mealTable;
  final TextStyle textStyle;

  const _MealTableCard({
    required this.mealTable,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    // ⚠️ 여기부터는 MealTable 구조에 맞게 자유롭게 바꾸면 됨
    // 일단 예시로 title + 메뉴 리스트라고 가정
    final List<String> lunchContent;
    lunchContent = [
      for(var rice in mealTable.meals!.lunch.rice) rice,
      mealTable.meals!.lunch.soup,
      for(var dish in mealTable.meals!.lunch.dishes) dish,
      mealTable.meals!.lunch.kimchi,
      for(var item in mealTable.meals!.lunch.plusCorner) item,
    ];

    final List<String> dinnerContent;
    dinnerContent = [
      for(var rice in mealTable.meals!.dinner.rice) rice,
      mealTable.meals!.dinner.soup,
      for(var dish in mealTable.meals!.dinner.dishes) dish,
      mealTable.meals!.dinner.kimchi,
      for(var item in mealTable.meals!.dinner.plusCorner) item,
    ];

    final List<String> date = mealTable.date!.split("-");

    return Container(
      padding: const EdgeInsets.all(12),
      width: double.infinity,
      decoration: BoxDecoration(
        color: CupertinoColors.systemBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.black26,
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(date[1]+"월 "+date[2]+"일",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),

          if(lunchContent.join(", ") != ", ") ...[
          _infoBadge(str: "점심"),
          const SizedBox(height: 2),
            Text(lunchContent.join(", ")),
          const SizedBox(height: 4)
          ],

          if(dinnerContent.join(", ") != ", ") ...[
            _infoBadge(str: "저녁"),
            const SizedBox(height: 2),
            Text(dinnerContent.join(", ")),
            const SizedBox(height: 4)
          ],
        ],
      ),
    );
  }
}

class _infoBadge extends StatelessWidget {
  final String str;

  const _infoBadge({
    required this.str
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 0),
      decoration: BoxDecoration(
        color: CupertinoColors.systemBackground,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: Colors.grey,
          width: 1.5,
        ),
      ),
      child: Text(str),
    );
  }
}
