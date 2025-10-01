import 'dart:convert';

import 'package:api_class_bloc/features/Police/bloc/police_station_state.dart';
import 'package:api_class_bloc/features/Police/models/police_station_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class PoliceStstionCubit extends Cubit<PoliceStationState> {
  PoliceStstionCubit() : super(PoliceStationInitial());

  Future createPoliceStstion(
    final String? name,
    final String? number,
    final String? lattitude,
    final String? longitude,
    final String? address,
    final String? zipCode,
    final String? country,
    final String? phone,
    final String? tnt,
  ) async {
    emit(PoliceStationLoading());

    try {
      final Map<String, dynamic> requestBody = {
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

      final response = await http.post(
        Uri.parse("https://goapi.thedogspot23.app/api/police"),

        headers: {"Content-Type": "application/json"},

        body: json.encode(requestBody),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = json.decode(response.body);

        final createStation  = PoliceStationModel.fromJson(responseData);

        emit(PoliceStationCreated(createStation));
      }
    } catch (e) {
      emit(PoliceStationError(e.toString()));
    }
  }
}
