import 'dart:async';

class NumberCreator {
  NumberCreator() {
    // สร้าง timer ที่ยิง event ทุก 1 วินาที
    _timer = Timer.periodic(Duration(seconds: 1), (t) {
      _controller.sink.add(_count);  // ส่งค่าออกทาง stream
      _count++;
    });
  }

  // ตัวนับค่าเริ่มต้น
  int _count = 1;

  // StreamController
  final StreamController<int> _controller = StreamController<int>();

  // Timer
  late Timer _timer;

  // Getter สำหรับให้คนอื่นฟัง stream
  Stream<int> get stream => _controller.stream;

  // ต้องมี method สำหรับปิด Stream + Timer
  void dispose() {
    _timer.cancel();
    _controller.close();
  }
}

void main() {
 /* final creator = NumberCreator();

  creator.stream.listen((value) {
    print("Received: $value");
  });

  // ปิดหลัง 6 วินาที
  Future.delayed(Duration(seconds: 6), () {
    creator.dispose();
    print("Stream closed");
  });*/

 final myStream = NumberCreator().stream;
 final subscription = myStream.listen(
  (data)=> print('Data:$data'), 
  
    
  );

   final subscription2 = myStream.listen(
  (data)=> print('Data:$data'), );


}

