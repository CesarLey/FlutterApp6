import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState.initial());

  void increment() {
    emit(state.copyWith(counter: state.counter + 1));
  }

  void decrement() {
    if (state.counter > 0) {
      emit(state.copyWith(counter: state.counter - 1));
    }
  }

  void reset() {
    emit(state.copyWith(counter: 0));
  }
}