// To parse this JSON data, do
//
//     final policeStationModel = policeStationModelFromJson(jsonString);

import 'dart:convert';


class PoliceStationModel {
  String? id;
  String? name;
  String? number;
  String? lattitude;
  String? longitude;
  String? address;
  String? zipCode;
  String? country;
  String? phone;
  String? tnt;

  PoliceStationModel({
    this.id,
    this.name,
    this.number,
    this.lattitude,
    this.longitude,
    this.address,
    this.zipCode,
    this.country,
    this.phone,
    this.tnt,
  });

  factory PoliceStationModel.fromJson(Map<String, dynamic> json) => PoliceStationModel(
    id: json["_id"],
    name: json["name"],
    number: json["number"],
    lattitude: json["lattitude"],
    longitude: json["longitude"],
    address: json["address"],
    zipCode: json["zipCode"],
    country: json["country"],
    phone: json["phone"],
    tnt: json["tnt"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "number": number,
    "lattitude": lattitude,
    "longitude": longitude,
    "address": address,
    "zipCode": zipCode,
    "country": country,
    "phone": phone,
    "tnt": tnt,
  };
}
