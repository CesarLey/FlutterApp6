import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:counterapp/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:counterapp/core/themes/app_text_styles.dart';
import 'package:counterapp/features/counter/presentation/widgets/custom_floating_action_button.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const _CounterView(),
    );
  }
}

class _CounterView extends StatelessWidget {
  const _CounterView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<CounterCubit>().reset();
            },
          ),
        ],
      ),
      body: Center(
        child: BlocBuilder<CounterCubit, CounterState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${state.counter}',
                  style: AppTextStyles.counterNumber,
                ),
                Text(
                  state.counter == 1 ? 'click' : 'clicks',
                  style: AppTextStyles.counterLabel,
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomFloatingActionButton(
            icon: Icons.remove,
            onPressed: () {
              context.read<CounterCubit>().decrement();
            },
          ),
          const SizedBox(height: 10),
          CustomFloatingActionButton(
            icon: Icons.refresh,
            onPressed: () {
              context.read<CounterCubit>().reset();
            },
          ),
          const SizedBox(height: 10),
          CustomFloatingActionButton(
            icon: Icons.add,
            onPressed: () {
              context.read<CounterCubit>().increment();
            },
          ),
        ],
      ),
    );
  }
}