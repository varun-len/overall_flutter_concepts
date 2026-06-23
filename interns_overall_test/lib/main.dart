import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:interns_overall_test/framework/utils/objectbox_setup.dart';
import 'package:interns_overall_test/framework/utils/session.dart';
import 'package:interns_overall_test/ui/home/home.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';
import 'framework/dependency_injection/injections.dart';

late ObjectBox objectBox;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  objectBox = await ObjectBox.create();
  await Hive.initFlutter();
  await Hive.openBox(AppConstants.strUserBox);
  Session.setUserToken =
      "eyJraWQiOiIyZDIwYTY1OS00ZGM5LTQwOGYtOWRlZS00ZTU0Yjk4NTc0OTEiLCJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJrb2R5LWNsaWVudCIsImF1ZCI6ImtvZHktY2xpZW50IiwibmJmIjoxNzc2ODU2MTA1LCJpc3MiOiJodHRwOi8vbG9jYWxob3N0OjkwMDAiLCJleHAiOjE3Nzk0NDgxMDUsImlhdCI6MTc3Njg1NjEwNSwidXNlciI6ImtvZHl0ZXN0LjIwMjBAZ21haWwuY29tfkVNQUlMISFVU0VSI0FQUCIsImp0aSI6IjA4Y2VkMjIwLTBiNmItNDBjMi1iZTgxLWIxMjlhNDhhMWQ3NCIsImF1dGhvcml0aWVzIjpbIlJPTEVfU1VQRVJfQURNSU4iXX0.isqpbSnmv37XaQzYQo1wT0nac1OtA5J72_M2N4w3FbpTpvB_4LUdItBEtKsw7ENXpFqOzqj4iWb8H-Ai5_ibPoPRh-_SUXbVNApIwDtTMraxt8_KOyRXFp98uq27nGEdCv0b1lA48K2U9rI9FBinESIWecR7oGgXM9gFAlTcYUpumQyTmL5HRL5vx9bLcVBMT9x4-gQ7rSsdqelZKkssLG4vnOYq8lvig5RBLUzcB7KP0vp5uxij1wVm_n5P59BQKtokg6hS2Y2cg1gUaRDDPQH1ptLJrjInz5y1BL3iTOiouFvBvCBrkerU2gS_bYMmADpszEAxayWYIt93EMCfAg";

  await configureSetup();
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}