// To parse this JSON data, do
//
//     final tripModel = tripModelFromJson(jsonString);

import 'dart:convert';

TripModel tripModelFromJson(String str) => TripModel.fromJson(json.decode(str));

String tripModelToJson(TripModel data) => json.encode(data.toJson());

class TripModel {
  final int? pageNumber;
  final List<DataModel>? data;
  final bool? hasNextPage;
  final int? totalPages;
  final bool? hasPreviousPage;
  final int? pageSize;
  final String? message;
  final int? totalCount;
  final int? status;

  TripModel({
    this.pageNumber,
    this.data,
    this.hasNextPage,
    this.totalPages,
    this.hasPreviousPage,
    this.pageSize,
    this.message,
    this.totalCount,
    this.status,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) => TripModel(
    pageNumber: json["pageNumber"],
    data: json["data"] == null ? [] : List<DataModel>.from(json["data"]!.map((x) => DataModel.fromJson(x))),
    hasNextPage: json["hasNextPage"],
    totalPages: json["totalPages"],
    hasPreviousPage: json["hasPreviousPage"],
    pageSize: json["pageSize"],
    message: json["message"],
    totalCount: json["totalCount"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "pageNumber": pageNumber,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "hasNextPage": hasNextPage,
    "totalPages": totalPages,
    "hasPreviousPage": hasPreviousPage,
    "pageSize": pageSize,
    "message": message,
    "totalCount": totalCount,
    "status": status,
  };
}

class DataModel {
  final String? uuid;
  final String? name;
  final Mall? mall;
  final int? scheduledStartDate;
  final int? scheduledEndDate;
  final bool? active;
  final String? cancellationReason;
  final String? tripStatus;
  final String? tripType;
  final bool? canStartTrip;
  final bool? canModifyTrip;
  final List<String>? nextTripStatus;
  final List<AgentTripParticipantDto>? agentTripParticipantDtOs;
  final bool? canAddExpense;
  final List<dynamic>? expenseList;

  DataModel({
    this.uuid,
    this.name,
    this.mall,
    this.scheduledStartDate,
    this.scheduledEndDate,
    this.active,
    this.cancellationReason,
    this.tripStatus,
    this.tripType,
    this.canStartTrip,
    this.canModifyTrip,
    this.nextTripStatus,
    this.agentTripParticipantDtOs,
    this.canAddExpense,
    this.expenseList,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) => DataModel(
    uuid: json["uuid"],
    name: json["name"],
    mall: json["mall"] == null ? null : Mall.fromJson(json["mall"]),
    scheduledStartDate: json["scheduledStartDate"],
    scheduledEndDate: json["scheduledEndDate"],
    active: json["active"],
    cancellationReason: json["cancellationReason"],
    tripStatus: json["tripStatus"],
    tripType: json["tripType"],
    canStartTrip: json["canStartTrip"],
    canModifyTrip: json["canModifyTrip"],
    nextTripStatus: json["nextTripStatus"] == null ? [] : List<String>.from(json["nextTripStatus"]!.map((x) => x)),
    agentTripParticipantDtOs: json["agentTripParticipantDTOs"] == null ? [] : List<AgentTripParticipantDto>.from(json["agentTripParticipantDTOs"]!.map((x) => AgentTripParticipantDto.fromJson(x))),
    canAddExpense: json["canAddExpense"],
    expenseList: json["expenseList"] == null ? [] : List<dynamic>.from(json["expenseList"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "uuid": uuid,
    "name": name,
    "mall": mall?.toJson(),
    "scheduledStartDate": scheduledStartDate,
    "scheduledEndDate": scheduledEndDate,
    "active": active,
    "cancellationReason": cancellationReason,
    "tripStatus": tripStatus,
    "tripType": tripType,
    "canStartTrip": canStartTrip,
    "canModifyTrip": canModifyTrip,
    "nextTripStatus": nextTripStatus == null ? [] : List<dynamic>.from(nextTripStatus!.map((x) => x)),
    "agentTripParticipantDTOs": agentTripParticipantDtOs == null ? [] : List<dynamic>.from(agentTripParticipantDtOs!.map((x) => x.toJson())),
    "canAddExpense": canAddExpense,
    "expenseList": expenseList == null ? [] : List<dynamic>.from(expenseList!.map((x) => x)),
  };
}

class AgentTripParticipantDto {
  final String? uuid;
  final List<AgentParticipantHistoryDto>? agentParticipantHistoryDtOs;
  final String? agentProfileUuid;
  final String? agentProfileName;
  final String? agentProfileImageUrl;
  final String? agentProfileEmail;
  final String? agentProfileContactNumber;

  AgentTripParticipantDto({
    this.uuid,
    this.agentParticipantHistoryDtOs,
    this.agentProfileUuid,
    this.agentProfileName,
    this.agentProfileImageUrl,
    this.agentProfileEmail,
    this.agentProfileContactNumber,
  });

  factory AgentTripParticipantDto.fromJson(Map<String, dynamic> json) => AgentTripParticipantDto(
    uuid: json["uuid"],
    agentParticipantHistoryDtOs: json["agentParticipantHistoryDTOs"] == null ? [] : List<AgentParticipantHistoryDto>.from(json["agentParticipantHistoryDTOs"]!.map((x) => AgentParticipantHistoryDto.fromJson(x))),
    agentProfileUuid: json["agentProfileUuid"],
    agentProfileName: json["agentProfileName"],
    agentProfileImageUrl: json["agentProfileImageUrl"],
    agentProfileEmail: json["agentProfileEmail"],
    agentProfileContactNumber: json["agentProfileContactNumber"],
  );

  Map<String, dynamic> toJson() => {
    "uuid": uuid,
    "agentParticipantHistoryDTOs": agentParticipantHistoryDtOs == null ? [] : List<dynamic>.from(agentParticipantHistoryDtOs!.map((x) => x.toJson())),
    "agentProfileUuid": agentProfileUuid,
    "agentProfileName": agentProfileName,
    "agentProfileImageUrl": agentProfileImageUrl,
    "agentProfileEmail": agentProfileEmail,
    "agentProfileContactNumber": agentProfileContactNumber,
  };
}

class AgentParticipantHistoryDto {
  final int? actualStartTime;
  final int? actualEndTime;

  AgentParticipantHistoryDto({
    this.actualStartTime,
    this.actualEndTime,
  });

  factory AgentParticipantHistoryDto.fromJson(Map<String, dynamic> json) => AgentParticipantHistoryDto(
    actualStartTime: json["actualStartTime"],
    actualEndTime: json["actualEndTime"],
  );

  Map<String, dynamic> toJson() => {
    "actualStartTime": actualStartTime,
    "actualEndTime": actualEndTime,
  };
}

class Mall {
  final String? uuid;
  final String? name;
  final String? cityUuid;
  final String? cityName;
  final String? stateUuid;
  final String? stateName;
  final String? countryUuid;
  final String? countryName;
  final double? longitude;
  final double? latitude;
  final String? address;
  final String? imageUrl;
  final bool? active;

  Mall({
    this.uuid,
    this.name,
    this.cityUuid,
    this.cityName,
    this.stateUuid,
    this.stateName,
    this.countryUuid,
    this.countryName,
    this.longitude,
    this.latitude,
    this.address,
    this.imageUrl,
    this.active,
  });

  factory Mall.fromJson(Map<String, dynamic> json) => Mall(
    uuid: json["uuid"],
    name: json["name"],
    cityUuid: json["cityUuid"],
    cityName: json["cityName"],
    stateUuid: json["stateUuid"],
    stateName: json["stateName"],
    countryUuid: json["countryUuid"],
    countryName: json["countryName"],
    longitude: json["longitude"]?.toDouble(),
    latitude: json["latitude"]?.toDouble(),
    address: json["address"],
    imageUrl: json["imageUrl"],
    active: json["active"],
  );

  Map<String, dynamic> toJson() => {
    "uuid": uuid,
    "name": name,
    "cityUuid": cityUuid,
    "cityName": cityName,
    "stateUuid": stateUuid,
    "stateName": stateName,
    "countryUuid": countryUuid,
    "countryName": countryName,
    "longitude": longitude,
    "latitude": latitude,
    "address": address,
    "imageUrl": imageUrl,
    "active": active,
  };
}
