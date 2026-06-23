import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:interns_overall_test/framework/dependency_injection/injections.config.dart';

final getIt = GetIt.instance;

@injectableInit
Future<void> configureSetup() async{
  getIt.init();
}