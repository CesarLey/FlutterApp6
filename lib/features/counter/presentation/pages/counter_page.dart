import 'package:counterapp/features/counter/presentation/widgets/custom_floating_action_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:counterapp/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const CounterView(),
    );
  }
}

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final counterCubit = context.read<CounterCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Counter App',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.normal,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${state.counter}',
                  style: textStyles.displayLarge,
                ),
                Text(
                  'clicks...',
                  style: textStyles.bodyLarge,
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomFloatingActionButton(
                  icon: Icons.remove,
                  onPressed: state.counter == 0 ? null : () => counterCubit.decrement(),
                  tooltip: 'Decrement',
                ),
                CustomFloatingActionButton(
                  icon: Icons.refresh_rounded,
                  onPressed: state.counter == 0 ? null : () => counterCubit.reset(),
                  tooltip: 'Reset',
                ),
                CustomFloatingActionButton(
                  icon: Icons.add,
                  onPressed: () => counterCubit.increment(),
                  tooltip: 'Increment',
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}