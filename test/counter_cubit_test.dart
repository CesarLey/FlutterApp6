import 'package:bloc_test/bloc_test.dart';
import 'package:counterapp/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CounterCubit', () {
    late CounterCubit counterCubit;

    setUp(() {
      counterCubit = CounterCubit();
    });

    tearDown(() {
      counterCubit.close();
    });

    test('initial state is CounterState with counter 0', () {
      expect(counterCubit.state.counter, equals(0));
    });

    blocTest<CounterCubit, CounterState>(
      'emits [CounterState(counter: 1)] when increment is called',
      build: () => counterCubit,
      act: (cubit) => cubit.increment(),
      expect: () => [const CounterState(counter: 1)],
    );

    blocTest<CounterCubit, CounterState>(
      'emits [CounterState(counter: 2)] when increment is called twice',
      build: () => counterCubit,
      act: (cubit) {
        cubit.increment();
        cubit.increment();
      },
      expect: () => [
        const CounterState(counter: 1),
        const CounterState(counter: 2),
      ],
    );

    blocTest<CounterCubit, CounterState>(
      'emits [CounterState(counter: 0)] when decrement is called from 1',
      build: () => counterCubit,
      seed: () => const CounterState(counter: 1),
      act: (cubit) => cubit.decrement(),
      expect: () => [const CounterState(counter: 0)],
    );

    blocTest<CounterCubit, CounterState>(
      'does not emit when decrement is called from 0',
      build: () => counterCubit,
      act: (cubit) => cubit.decrement(),
      expect: () => [],
    );

    blocTest<CounterCubit, CounterState>(
      'emits [CounterState(counter: 0)] when reset is called',
      build: () => counterCubit,
      seed: () => const CounterState(counter: 5),
      act: (cubit) => cubit.reset(),
      expect: () => [const CounterState(counter: 0)],
    );
  });
}