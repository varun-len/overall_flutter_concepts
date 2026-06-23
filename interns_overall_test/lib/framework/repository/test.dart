import 'package:objectbox/objectbox.dart';

@Entity()
class TestModel{
  @Id()
  int id;
  String name;
  String email;

  TestModel({this.id = 0, required this.name, required this.email});
}