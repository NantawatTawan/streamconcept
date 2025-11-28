import 'dart:async';

// Stream that emits numbers 1 to 5
Stream<int> counterStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}

Future<void> main() async {
  print("Start streaming...");

  await for (var number in counterStream()) {
    print("Received: $number");
  }

  print("Stream finished!");
}
