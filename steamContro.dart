import 'dart:async';

void main() async {
  final controller = StreamController<String>();

  // Listener
  controller.stream.listen(
    (data) => print("📥 Received: $data"),
    onError: (e) => print("❌ Error: $e"),
    onDone: () => print("🏁 Stream closed"),
  );

  // Simulate sending data one by one
  Future(() async {
    for (int i = 1; i <= 5; i++) {
      await Future.delayed(Duration(seconds: 1)); 
      controller.add("Message #$i");
    }

    // Add error (optional)
    await Future.delayed(Duration(seconds: 1));
    controller.addError("Oops! Something happened.");

    // Close stream
    await Future.delayed(Duration(seconds: 1));
    await controller.close();
  });
}
