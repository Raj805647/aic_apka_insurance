import 'package:base_module/shared_pref/shared_prefs.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'aic_apka_insurance_app.dart';

// final SharedPrefs sharedPrefs = SharedPrefs();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await sharedPrefs.init();

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.edgeToEdge,
  );
  runApp(const AicApkaInsuranceApp());
}

//https://crank-early-59375664.figma.site/
// https://kinder-smudge-87253375.figma.site/