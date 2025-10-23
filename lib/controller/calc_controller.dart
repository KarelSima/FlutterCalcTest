import 'package:flutter/foundation.dart';
import 'package:myapp/model/calc_model.dart';

class CalculatorController with ChangeNotifier {
  Calculation currentCalculation = Calculation();
  List<Calculation> calculations = List.empty(growable: true);

  CalculatorController() {
    final kladneVysledky = calculations.where((cal) {
      if (cal.result > 0) {
        return true;
      } else {
        return false;
      }
    });

    for (var k in kladneVysledky) {
      debugPrint(k.result.toString());
    }
  }

  void addNumberToCalculation(String number) {
    if (currentCalculation.operator == null) {
      String tempNumber = currentCalculation.number1.toString();
      tempNumber += number;
      currentCalculation.number1 = int.parse(tempNumber);
    } else {
      String tempNumber = currentCalculation.number2.toString();
      tempNumber += number;
      currentCalculation.number2 = int.parse(tempNumber);
    }
  }

  void addOperationToCalculation(Operator operatorArg) {
    currentCalculation.operator = operatorArg;
  }

  void calculate() {
    switch (currentCalculation.operator) {
      case Operator.add:
        currentCalculation.result =
            currentCalculation.number1 + currentCalculation.number2;
        break;
      case Operator.subtract:
        currentCalculation.result =
            currentCalculation.number1 - currentCalculation.number2;
        break;
      case Operator.multiply:
        currentCalculation.result =
            currentCalculation.number1 * currentCalculation.number2;
        break;
      case Operator.divide:
        currentCalculation.result =
            (currentCalculation.number1 / currentCalculation.number2).toInt();
        break;
      default:
        return;
    }

    calculations.add(currentCalculation);
    currentCalculation = Calculation();

    notifyListeners();
  }

  String getAllCalculationsAsString() {
    String sCalculations = "";
    for (var calc in calculations) {
      sCalculations +=
          " ${calc.number1.toStringAsFixed(2)} ${calc.operator.toString()} ${calc.number2.toStringAsFixed(2)} = ${calc.result.toStringAsFixed(2)} \r\n";
    }
    return sCalculations;
  }
}
