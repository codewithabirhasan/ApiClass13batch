import 'package:api_class_bloc/features/Police/models/police_station_model.dart';
import 'package:equatable/equatable.dart';

abstract class PoliceStationState {}

class PoliceStationInitial extends PoliceStationState {}

class PoliceStationLoading extends PoliceStationState {}

class PoliceStationLoaded extends PoliceStationState {
  final List<PoliceStationModel> policeStstion;

  PoliceStationLoaded(this.policeStstion);
}

class PoliceStationCreated extends PoliceStationState {
  final PoliceStationModel policeStationModel;

  PoliceStationCreated(this.policeStationModel);
}

class PoliceStationError extends PoliceStationState {
  final String message;

  PoliceStationError(this.message);
}
