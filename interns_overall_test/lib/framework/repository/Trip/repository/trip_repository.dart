import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:interns_overall_test/framework/provider/api_result.dart';
import 'package:interns_overall_test/framework/provider/dio/dio_client.dart';
import 'package:interns_overall_test/framework/provider/network_exceptions.dart';
import 'package:interns_overall_test/framework/repository/Trip/contract/trip_contract.dart';
import 'package:interns_overall_test/framework/repository/Trip/model/trip_entity.dart';
import 'package:interns_overall_test/framework/repository/Trip/model/trip_model.dart';
import 'package:interns_overall_test/main.dart';

@LazySingleton(as: TripContract)
class TripRepository extends TripContract {
  final DioClient dioClient;

  TripRepository(this.dioClient);

  @override
  Future<ApiResult<TripModel>> fetchTrips() async {
    debugPrint('--- Initiating Fetch Trips API (POST) ---');
    try {
      // Using postResult as the endpoint likely expects POST for listing
      final response = await dioClient.postResult(
        "http://cloud1.kodyinfotech.com:9551/field-go/agent/trip/list?pageNumber=1&pageSize=15",
        {}, // Sending an empty body
        isTokenRequiredInHeader: true,
      );

      debugPrint('API Response Body: ${response.data}');

      if (response.data != null &&
          (response.data['status'] == 200 || response.statusCode == 200)) {
        final tripModel = TripModel.fromJson(response.data);
        if (tripModel.data != null && tripModel.data!.isNotEmpty) {
          debugPrint('Successfully fetched ${tripModel.data!.length} trips');
          await saveTripsLocally(tripModel.data!);
        } else {
          debugPrint('API call succeeded but returned 0 trips');
        }
        return Success(data: tripModel);
      } else {
        final msg = response.data is Map
            ? response.data['message']
            : 'Agent trip not found';
        debugPrint('API Error Message: $msg');
        return Failure(error: NetworkExceptions(msg ?? 'Unauthorized Access'));
      }
    } catch (e) {
      debugPrint('Exception in fetchTrips: $e');
      return Failure(error: NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<List<DataModel>> fetchLocalTrips() async {
    try {
      final box = objectBox.store.box<TripEntity>();
      final entities = box.getAll();
      return entities.map((e) =>
          DataModel(
            uuid: e.uuid,
            name: e.name,
            mall: Mall(name: e.mallName),
            scheduledStartDate: e.scheduledStartDate,
            scheduledEndDate: e.scheduledEndDate,
            tripStatus: e.tripStatus,
            active: e.active,
          )).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> saveTripsLocally(List<DataModel> trips) async {
    try {
      final box = objectBox.store.box<TripEntity>();
      box.removeAll();
      final entities = trips.map((t) =>
          TripEntity(
            uuid: t.uuid,
            name: t.name,
            mallName: t.mall?.name,
            scheduledStartDate: t.scheduledStartDate,
            scheduledEndDate: t.scheduledEndDate,
            tripStatus: t.tripStatus,
            active: t.active,
          )).toList();
      box.putMany(entities);
    } catch (e) {}
  }

  @override
  Future<void> clearLocalTrips() async {
    try {
      final box = objectBox.store.box<TripEntity>();
      box.removeAll();
    } catch (e) {}
  }
}
