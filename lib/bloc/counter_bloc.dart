import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(0)) {
    on<CounterIncrement>((event, emit) {
      emit(CounterState(state.counterValue + 1));
    });

    on<CounterDecrement>((event, emit) {
      emit(CounterState(state.counterValue - 1));
    });

    on<CounterReset>((event, emit) {
      emit(const CounterState(0));
    });
  }
}
