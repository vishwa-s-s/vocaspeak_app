import 'package:flutter_test/flutter_test.dart';
import 'package:vocaspeak/core/constants/app_constants.dart';

void main() {
  test('AppConstants has expected app name', () {
    expect(AppConstants.appName, 'VocaSpeak');
  });
}
