import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:path/path.dart' as path;

void main() {
  group('SimpleMath', () {
    SimpleMath simpleMath;
    MockNum _num1;
    MockNum _num2;

    setUp(() {
      simpleMath = SimpleMath();
      _num1 = MockNum();
      _num2 = MockNum();
    });

    test('setNumbers should set numbers correctly', () {
      simpleMath.setNumbers(_num1, _num2);
      expect(simpleMath._num1, _num1);
      expect(simpleMath._num2, _num2);
    });

    test('add should return correct result when numbers are set', () {
      when(_num1 + _num2).thenReturn(10.0);
      simpleMath.setNumbers(_num1, _num2);
      expect(simpleMath.add(), 10.0);
    });

    test('subtract should return correct result when numbers are set', () {
      when(_num1 - _num2).thenReturn(5.0);
      simpleMath.setNumbers(_num1, _num2);
      expect(simpleMath.subtract(), 5.0);
    });

    test('add should throw exception if numbers are not set', () {
      expect(() => simpleMath.add(), throwsException);
    });

    test('subtract should throw exception if numbers are not set', () {
      expect(() => simpleMath.subtract(), throwsException);
    });
  });
}

class MockNum extends Mock implements num {}