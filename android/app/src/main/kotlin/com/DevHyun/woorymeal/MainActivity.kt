package com.DevHyun.woorymeal

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.DevHyun.woorymeal/config")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getMealApiUrl" -> result.success(BuildConfig.MEAL_API_URL)
                    else -> result.notImplemented()
                }
            }
    }
}
