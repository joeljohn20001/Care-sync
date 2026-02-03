import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/database/DataManager.dart';

import '../models/Medicine.dart';

abstract class AddMedicineEvent {}

class AddNewMedicineEvent extends AddMedicineEvent {
  final String name;
  final String type;
  final int dose;
  final int amount;
  final String fromDate;
  final String toDate;
  final String time;

  AddNewMedicineEvent(this.name, this.type, this.dose, this.amount,
      this.fromDate, this.toDate, this.time);
}

class RegisterEvent extends AddMedicineEvent {}

// States
abstract class AddMedicineState {}

class AuthInitial extends AddMedicineState {}

// Bloc
class AddMedicineBloc extends Bloc<AddMedicineEvent, AddMedicineState> {
  AddMedicineBloc() : super(AuthInitial());

  @override
  Stream<AddMedicineState> mapEventToState(AddMedicineEvent event) async* {
    if (event is AddNewMedicineEvent) {
      DataManager().insertPills(Medicine(
          name: event.name,
          type: event.type,
          dose: event.dose,
          amount: event.amount,
          alarm: true,
          time: event.time,
          fromDate: '',
          toDate: ''));
    } else if (event is RegisterEvent) {}
  }
}
