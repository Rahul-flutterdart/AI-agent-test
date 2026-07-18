class SimpleMath {
  num _num1;
  num _num2;

  void setNumbers(num num1, num num2) {
    if (num1 == null || num2 == null) return;
    _num1 = num1;
    _num2 = num2;
  }

  num add() {
    if (_num1 == null || _num2 == null) throw Exception("Numbers not set");
    return _num1 + _num2;
  }

  num subtract() {
    if (_num1 == null || _num2 == null) throw Exception("Numbers not set");
    return _num1 - _num2;
  }
}