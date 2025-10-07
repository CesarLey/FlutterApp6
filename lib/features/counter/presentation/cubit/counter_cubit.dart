import 'package:bloc/bloc.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterState(counter: 0));

  void increment() {
    emit(CounterState(counter: state.counter + 1));
  }

  void decrement() {
    if (state.counter > 0) {
      emit(CounterState(counter: state.counter - 1));
    }
  }

  void reset() {
    emit(const CounterState(counter: 0));
  }
}
