import 'package:flutter/material.dart';
import 'package:redux/redux.dart';
import 'package:flutter_redux/flutter_redux.dart';

/// STATE
class AppState {
  final int counter;

  AppState(this.counter);
}

/// ACTIONS
class IncrementAction {}

class DecrementAction {}

class ResetAction {}

/// REDUCER
AppState reducer(AppState state, dynamic action) {
  if (action is IncrementAction) {
    return AppState(state.counter + 1);
  }

  if (action is DecrementAction) {
    return AppState(state.counter - 1);
  }

  if (action is ResetAction) {
    return AppState(0);
  }

  return state;
}

/// STORE
final Store<AppState> store = Store<AppState>(
  reducer,
  initialState: AppState(0),
);

class ReduxPage extends StatelessWidget {
  const ReduxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreProvider<AppState>(
      store: store,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Redux State Management"),
        ),
        body: Center(
          child: StoreConnector<AppState, int>(
            converter: (store) => store.state.counter,
            builder: (context, counter) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.sync,
                    size: 80,
                    color: Colors.blue,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Redux Counter Example",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "$counter",
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          store.dispatch(
                            DecrementAction(),
                          );
                        },
                        child: const Icon(Icons.remove),
                      ),

                      const SizedBox(width: 20),

                      ElevatedButton(
                        onPressed: () {
                          store.dispatch(
                            IncrementAction(),
                          );
                        },
                        child: const Icon(Icons.add),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      store.dispatch(
                        ResetAction(),
                      );
                    },
                    child: const Text("Reset"),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}