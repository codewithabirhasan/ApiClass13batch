import 'package:api_class_bloc/features/Police/models/police_station_model.dart';
import 'package:equatable/equatable.dart';

abstract class PoliceStationState {}

class PoliceStationInitial extends PoliceStationState {}

class PoliceStationLoading extends PoliceStationState {}

// Get All Police Station State
class PoliceStationLoaded extends PoliceStationState {
  final List<PoliceStationModel> policeStstion;
  PoliceStationLoaded(this.policeStstion);
}

// Create Police Station State

class PoliceStationCreated extends PoliceStationState {
  final PoliceStationModel policeStationModel;

  PoliceStationCreated(this.policeStationModel);
}


// Update Police Station State
  class PoliceStationUpdated extends PoliceStationState{
     final PoliceStationModel policeStationModel;
      PoliceStationUpdated(this.policeStationModel);

  }

// Delete Police Station State

  class PoliceStationDeleted extends PoliceStationState{
      final String message;
      PoliceStationDeleted(this.message);

  }

// Error State
class PoliceStationError extends PoliceStationState {
  final String message;
  PoliceStationError(this.message);
}
