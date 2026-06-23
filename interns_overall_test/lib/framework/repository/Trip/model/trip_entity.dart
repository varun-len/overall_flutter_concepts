import 'package:objectbox/objectbox.dart';

@Entity()
class TripEntity {
  @Id()
  int id;
  String? uuid;
  String? name;
  String? mallName;
  int? scheduledStartDate;
  int? scheduledEndDate;
  String? tripStatus;
  bool? active;

  TripEntity({
    this.id = 0,
    this.uuid,
    this.name,
    this.mallName,
    this.scheduledStartDate,
    this.scheduledEndDate,
    this.tripStatus,
    this.active,
  });
}
