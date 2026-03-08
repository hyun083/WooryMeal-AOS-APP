import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'Meal.dart';

/// 여러 개의 Text를 세로로 보여주는 커스텀 위젯
class DailyView extends StatelessWidget {
  final Meal? meal;
  final EdgeInsetsGeometry padding;
  final double spacing;
  final TextStyle? textStyle;
  final String type;

  const DailyView({
    super.key,
    this.padding = const EdgeInsets.all(16.0),
    this.spacing = 8.0,
    this.textStyle,
    this.type = "lunch",
    required this.meal,
  });

  @override
  Widget build(BuildContext context) {
    final defaultStyle = textStyle ?? const TextStyle(fontSize: 16);
    List<Widget> menuContent = [];

    if(meal != null){
      menuContent = [
        for (var rice in meal!.rice) Text(rice, style: defaultStyle),
        Text(meal!.soup, style: defaultStyle),
        for (var dish in meal!.dishes) Text(dish, style: defaultStyle),
        Text(meal!.kimchi, style: defaultStyle),
        for (var item in meal!.plusCorner) Text(item, style: defaultStyle),
      ];
    }

    return Expanded(
      child: Container(
        height: 250,
        decoration: BoxDecoration(
          color: CupertinoColors.systemBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.black26,
            width: 1.2,
          ),
        ),
        padding: const EdgeInsets.all(0),
        child:
        Padding(
          padding: padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if(meal == null) ...[
                Expanded(
                    child: Center(
                      child: Text("미운영",style: TextStyle(fontWeight: FontWeight.bold)),
                    )
                )
              ]else ...[
                _infoBadge(str: type),
                const SizedBox(height: 4),
                Expanded(
                    child: SingleChildScrollView(
                        child: SizedBox(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: menuContent,
                          ),
                        )
                    )
                )
              ]
            ],
          ),
        ),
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
          width: 1.3,
        ),
      ),
      child: Text(
        str,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
