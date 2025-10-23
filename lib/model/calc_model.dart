enum Operator {
  add('+'),
  subtract('-'),
  multiply('*'),
  divide('/');

  final String value;
  const Operator(this.value);
}

class Calculation {
  int number1;
  int number2;
  Operator? operator;
  int result;

  Calculation({
    this.number1 = 0,
    this.number2 = 0,
    this.operator,
    this.result = 0,
  });
}
