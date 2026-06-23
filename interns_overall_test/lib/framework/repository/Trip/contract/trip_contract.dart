import 'package:interns_overall_test/framework/provider/api_result.dart';
import 'package:interns_overall_test/framework/repository/Trip/model/trip_model.dart';

abstract class TripContract {
  Future<ApiResult<TripModel>> fetchTrips();
  Future<List<DataModel>> fetchLocalTrips();
  Future<void> saveTripsLocally(List<DataModel> trips);
  Future<void> clearLocalTrips();
}
