import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/database/DataManager.dart';

import 'health_condition.dart';

abstract class HealthConditionEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchHealthCondition extends HealthConditionEvent {
  FetchHealthCondition();

  @override
  List<Object> get props => [];
}

class AddHealthCondition extends HealthConditionEvent {
  final HealthCondition condition;

  AddHealthCondition(this.condition);

  @override
  List<Object> get props => [condition];
}

class HealthConditionState extends Equatable {
  final List<HealthCondition> conditions;

  const HealthConditionState(this.conditions);

  @override
  List<Object> get props => [conditions];

  HealthConditionState copyWith({
    List<HealthCondition>? conditions,
  }) {
    return HealthConditionState(
      conditions ?? this.conditions,
    );
  }
}

class HealthConditionBloc
    extends Bloc<HealthConditionEvent, HealthConditionState> {
  HealthConditionBloc() : super(const HealthConditionState([])) {
    on<FetchHealthCondition>((event, emit) async {
      final data = await DataManager().getHealthConditions();
      var healthConditions =
          data.map((map) => HealthCondition.fromMap(map)).toList();
      emit(state.copyWith(conditions: healthConditions));
    });

    on<AddHealthCondition>((event, emit) async {
      await DataManager().addHealthCondition(event.condition.name);
      final data = await DataManager().getHealthConditions();
      var healthConditions =
          data.map((map) => HealthCondition.fromMap(map)).toList();

      emit(state.copyWith(conditions: healthConditions));
    });
  }
}
