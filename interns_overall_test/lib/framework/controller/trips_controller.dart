import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:interns_overall_test/framework/dependency_injection/injections.dart';
import 'package:interns_overall_test/framework/repository/Trip/contract/trip_contract.dart';
import 'package:interns_overall_test/framework/repository/Trip/model/trip_model.dart';
import 'package:interns_overall_test/framework/utils/session.dart';

final tripsControllerProvider = ChangeNotifierProvider<TripsController>((ref) => TripsController(getIt<TripContract>()));

class TripsController extends ChangeNotifier {
  final TripContract _tripContract;

  TripsController(this._tripContract) {
    controller.addListener(_onSearchChanged);
    switchValue = Session.getSwitchStatus;
    updateStatus(shouldNotify: false);
  }

  late bool switchValue;
  String status = "online";

  void toggleSwitchValue() {
    switchValue = !switchValue;
    Session.setSwitchStatus = switchValue;
    updateStatus();
    controller.clear();
    selectedStatus = "All";
    fetchTrips(); 
  }

  void updateStatus({bool shouldNotify = true}) {
    status = switchValue ? "online" : "offline";
    if (shouldNotify) notifyListeners();
  }

  final TextEditingController controller = TextEditingController();

  // Trips data
  List<DataModel> tripsList = [];
  bool isLoading = false;
  String? errorMessage;

  // Filter state
  String selectedStatus = "All";
  final List<String> statusFilters = ["All", "SCHEDULED", "ONGOING", "COMPLETED", "CANCELLED"];

  void setSelectedStatus(String value) {
    selectedStatus = value;
    notifyListeners();
  }

  Future<void> fetchTrips() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    if (switchValue) {
      final result = await _tripContract.fetchTrips();
      result.when(
        success: (data) {
          tripsList = data.data ?? [];
          isLoading = false;
          notifyListeners();
        },
        failure: (error) {
          errorMessage = error.message;
          isLoading = false;
          notifyListeners();
        },
      );
    } else {
      tripsList = await _tripContract.fetchLocalTrips();
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> syncData(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    // fetchTrips in Repository automatically clears local DB and saves new data
    final result = await _tripContract.fetchTrips();
    
    result.when(
      success: (data) async {
        if (!switchValue) {
          // If in offline mode, refresh the list from local DB after sync
          tripsList = await _tripContract.fetchLocalTrips();
        } else {
          tripsList = data.data ?? [];
        }
        isLoading = false;
        notifyListeners();
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Local data cleared and updated with latest online trips!')),
          );
        }
      },
      failure: (error) {
        isLoading = false;
        notifyListeners();
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Sync failed: ${error.message}')),
          );
        }
      },
    );
  }

  Future<void> deleteLocalData() async {
    await _tripContract.clearLocalTrips();
    if (!switchValue) {
      tripsList = [];
      notifyListeners();
    }
  }

  void _onSearchChanged() {
    if (!switchValue) {
      notifyListeners();
    }
  }

  List<DataModel> get filteredTrips {
    if (switchValue) {
      return tripsList;
    }

    var trips = tripsList;
    
    if (selectedStatus != "All") {
      trips = trips.where((trip) => trip.tripStatus?.toUpperCase() == selectedStatus.toUpperCase()).toList();
    }

    final query = controller.text.toLowerCase();
    if (query.isNotEmpty) {
      trips = trips.where((trip) {
        final nameMatch = trip.name?.toLowerCase().contains(query) ?? false;
        final mallMatch = trip.mall?.name?.toLowerCase().contains(query) ?? false;
        return nameMatch || mallMatch;
      }).toList();
    }

    return trips;
  }

  //color
  Color getStatusColor(String? status) {
    switch (status?.toUpperCase()) {
      case 'SCHEDULED':
        return Colors.green;
      case 'ONGOING':
        return Colors.purple;
      case 'COMPLETED':
        return Colors.green;
      case 'CANCELLED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  void dispose() {
    controller.removeListener(_onSearchChanged);
    controller.dispose();
    super.dispose();
  }
}
