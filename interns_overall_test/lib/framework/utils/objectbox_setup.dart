import 'package:interns_overall_test/framework/repository/test.dart';
import 'package:interns_overall_test/objectbox.g.dart';

class ObjectBox {
  late final Store store;
  late final Box<TestModel> userBox;

  ObjectBox._create(this.store) {
    userBox = Box<TestModel>(store);
  }

  static Future<ObjectBox> create() async {
    final store = await openStore();
    return ObjectBox._create(store);
  }
}