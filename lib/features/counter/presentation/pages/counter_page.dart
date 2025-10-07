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
        title: const Text('Counter App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => counterCubit.reset(),
          ),
        ],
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
                  state.counter == 1 ? 'click' : 'clicks',
                  style: textStyles.bodyLarge,
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomFloatingActionButton(
            icon: Icons.refresh_rounded,
            onPressed: () => counterCubit.reset(),
            tooltip: 'Reset',
          ),
          const SizedBox(height: 10),
          CustomFloatingActionButton(
            icon: Icons.add,
            onPressed: () => counterCubit.increment(),
            tooltip: 'Increment',
          ),
          const SizedBox(height: 10),
          CustomFloatingActionButton(
            icon: Icons.remove,
            onPressed: () => counterCubit.decrement(),
            tooltip: 'Decrement',
          ),
        ],
      ),
    );
  }
}