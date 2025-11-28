
import 'dart:async';

void main() {
  // 1) สร้าง StreamController (เป็นแหล่งข้อมูล)
  final controller = StreamController<int>();

  // 2) สร้าง StreamTransformer เพื่อดัดแปลงข้อมูล
  final transformer = StreamTransformer<int, String>.fromHandlers(
    handleData: (value, sink) {
      // ดัดแปลงข้อมูล ก่อนส่งต่อให้ listener
      sink.add("Number is: $value");
    },
    handleError: (error, stack, sink) {
      sink.add("Error happened: $error");
    },
    handleDone: (sink) {
      sink.close();
    },
  );

  // 3) นำ StreamController → ผ่าน transformer
  final transformedStream = controller.stream.transform(transformer);

  // 4) Listener รับข้อมูลที่ดัดแปลงแล้ว
  transformedStream.listen(
    (data) => print("📥 Received transformed: $data"),
    onDone: () => print("🏁 Stream closed"),
  );

  // 5) ฝั่ง Producer ค่อย ๆ ส่งข้อมูล
  Future(() async {
    for (var i = 1; i <= 5; i++) {
      await Future.delayed(Duration(seconds: 1));
      controller.add(i);
    }

    controller.close();
  });
}
