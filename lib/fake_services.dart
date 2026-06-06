import 'dart:math';

class  FakeServices {
  Future<String> getGreeting() async {
    await Future.delayed(Duration(seconds: 2));

    if (Random().nextDouble() < 0.3) {
      throw Exception('There was an error.');
    }
    return 'Hi Hope you are doing well.';
  }
}
