import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import 'dart:convert';
import 'Meal.dart';
import 'MenuViewModel.dart';
import 'WeeklyView.dart';
import 'DailyView.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
    [
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
    ],
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WooryMeal',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white70),
      ),
      home: const MyHomePage(title: 'WooryMeal'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with WidgetsBindingObserver{
  MenuViewModel vm = MenuViewModel();

  @override
  void initState() {
    super.initState();
    // 앱 생명주기 옵저버 등록
    WidgetsBinding.instance.addObserver(this);

    // 앱 처음 켜질 때 한 번 불러오기
    _fetchData();
  }

  @override
  void dispose() {
    // 옵저버 해제
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      // 앱이 다시 앞에 나왔을 때 데이터 다시 가져오기
      _fetchData();
    }
  }

  Future<void> _fetchData() async {
    try {
      // 1) 비동기 데이터 로드: setState 바깥
      await vm.fetchMenuData(); // Future를 반환하도록 구현되어 있어야 함

      if (!mounted) return;

      // 2) 결과만 반영: setState 안
      setState(() {
        print("fetchData success");
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        print(e is StateError ? e.message : 'fetchData fail!');
      });
    } finally {
      if (!mounted) return;
    }
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      /*
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,          // 스크롤 될 때 생기는 그림자 제거 (Material 3)
        shadowColor: Colors.transparent,    // 혹시 남는 그림자 색 제거
        surfaceTintColor: Colors.transparent, // M3에서 위에 덮어씌우는 틴트 제거
        backgroundColor: CupertinoColors.systemBackground,
        title: Text(widget.title),
      ),
      */
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Padding(padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 17),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center, // 가운데 정렬이면 center
                        children: [
                          SizedBox(
                            width: 100,
                            child:
                            Image.asset('assets/images/woory_logo.png'),
                          ),
                          Spacer(),
                          Text(vm.todayMenu?.order?.join(" → ") ?? ""),
                        ]
                    ),
                  ),
                  Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center, // 가운데 정렬이면 center
                      children:[
                        SizedBox(width: 15), // 간격
                        DailyView(meal: vm.todayMenu?.meals?.lunch, type: "오늘 점심",),
                        SizedBox(width: 8), // 간격
                        DailyView(meal: vm.todayMenu?.meals?.dinner, type: "오늘 저녁",),
                        SizedBox(width: 15), // 간격
                      ],
                    ),
                  ),
                  Expanded(
                      child: WeeklyView(weeklyMenus: vm.weeklyMenus)
                  ),
                ]
            ),
          ),
        ),
      ),
    );
  }
}
