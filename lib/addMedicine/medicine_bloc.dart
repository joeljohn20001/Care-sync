import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../alarm/alarm.dart';
import '../database/DataManager.dart';
import '../models/Medicine.dart';

abstract class MedicineEvent extends Equatable {}

class LoadMedicines extends MedicineEvent {
  @override
  List<Object?> get props => [];
}

class AddMedicine extends MedicineEvent {
  final Medicine medicine;
  final DateTime? selectedStartDate;
  final DateTime? selectedEndDate;
  final TimeOfDay? timeOfDay;

  AddMedicine(this.medicine, this.selectedStartDate, this.selectedEndDate,
      this.timeOfDay);

  @override
  @override
  List<Object?> get props => [];
}

// Bloc State
abstract class MedicineState extends Equatable {}

class MedicineInitial extends MedicineState {
  @override
  List<Object?> get props => [];
}

class OnAddNewMedicine extends MedicineState {
  final int id;

  OnAddNewMedicine(this.id);

  @override
  List<Object?> get props => [id];
}

class MedicineLoading extends MedicineState {
  @override
  List<Object?> get props => [];
}

class MedicineLoaded extends MedicineState {
  final List<Medicine> medicines;

  MedicineLoaded(this.medicines);
  @override
  List<Object?> get props => [medicines];
}

// Bloc
class MedicineBloc extends Bloc<MedicineEvent, MedicineState> {
  MedicineBloc() : super(MedicineInitial()) {
    on<LoadMedicines>((event, emit) async {
      emit(MedicineLoading());
      try {
        final dataManager = DataManager();
        final pills = await dataManager.getPills();
        final data = pills.map((map) => Medicine.fromMap(map)).toList();
        emit(MedicineLoaded(data));
      } catch (e) {
        if (kDebugMode) {
          print('Error adding medicine: $e');
        }
      }
    });

    on<AddMedicine>((event, emit) async {
      emit(MedicineLoading());
      await Future.delayed(const Duration(seconds: 1));
      try {
        final dataManager = DataManager();
        final id = await dataManager.insertPills(event.medicine);
        setAlarmInDateRange(
            combineDateAndTime(event.selectedStartDate!, event.timeOfDay!),
            combineDateAndTime(event.selectedEndDate!, event.timeOfDay!),
            id);
        emit(OnAddNewMedicine(id));
      } catch (e) {
        print('Error adding medicine: $e');
      }
    });
  }
}
