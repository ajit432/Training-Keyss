import 'package:flutter_bloc/flutter_bloc.dart';
import '../events/counter_event.dart';
import '../states/counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(0)) {
    // When IncrementEvent is added
    on<IncrementEvent>((event, emit) {
      emit(CounterState(state.counterValue + 1));
    });

    // When DecrementEvent is added
    on<DecrementEvent>((event, emit) {
      emit(CounterState(state.counterValue - 1));
    });
  }
}
