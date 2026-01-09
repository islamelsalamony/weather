import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocProvider, BlocBuilder;
import 'package:weather_project/cubit/counter_cubit.dart' show CounterCubit, CounterState;

class Counter extends StatelessWidget {
  const Counter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Counter",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Text(
                BlocProvider
                    .of<CounterCubit>(context)
                    .counter
                    .toString(),
                style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MaterialButton(
                    onPressed: () {
                      BlocProvider
                          .of<CounterCubit>(context)
                          .increment();
                    },
                    color: Colors.red,
                    child: Text("+", style: TextStyle(fontSize: 20)),
                  ),

                  MaterialButton(
                    onPressed: () {
                      BlocProvider
                          .of<CounterCubit>(context)
                          .reset();
                    },
                    color: Colors.green,
                    child: Text("Reset", style: TextStyle(fontSize: 20)),
                  ),

                  MaterialButton(
                    onPressed: () {
                      BlocProvider
                          .of<CounterCubit>(context)
                          .decrement();
                    },
                    color: Colors.yellow,
                    child: Text("-", style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
