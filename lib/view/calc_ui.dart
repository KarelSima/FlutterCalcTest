import 'package:flutter/material.dart';
import 'package:myapp/controller/calc_controller.dart';
import 'package:myapp/controller/time_controller.dart';
import 'package:myapp/model/calc_model.dart';
import 'package:myapp/view/widgets/display.dart';
import 'package:myapp/view/widgets/keyboard_button.dart';
import 'package:provider/provider.dart';

class CalcUI extends StatefulWidget {
  const CalcUI({super.key});

  @override
  CalcUIState createState() => CalcUIState();
}

class CalcUIState extends State<CalcUI> {
  List<List<String>> buttons = [
    ["7", "8", "9"],
    ["4", "5", "6"],
    ["1", "2", "3"],
    ["0", "<-", "C"],
  ];

  List<Operator> operators = [
    Operator.add,
    Operator.subtract,
    Operator.multiply,
    Operator.divide,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Display(value: getNumberToDisplay(context)),
        Display(value: context.watch<TimeController>().time),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for (var row in buttons)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var button in row)
                        KeyboardButton(
                          text: button,
                          onTap: () {
                            if (button == "C") {
                            } else if (button == "<-") {
                            } else {
                              context
                                  .read<CalculatorController>()
                                  .addNumberToCalculation(button);
                            }
                            setState(() {});
                          },
                        ),
                    ],
                  ),
              ],
            ),
            Column(
              children: [
                for (var operation in operators)
                  KeyboardButton(
                    text: operation.value,
                    onTap: () {
                      context
                          .read<CalculatorController>()
                          .addOperationToCalculation(operation);
                      setState(() {});
                    },
                  ),
              ],
            ),
          ],
        ),
        SizedBox(
          width: 484,
          height: 75,
          child: ElevatedButton(
            onPressed: () {
              context.read<CalculatorController>().calculate();
              setState(() {});
            },
            child: Text(
              "=",
              style: TextStyle(fontSize: 60.0, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  int historyCount = 0;

  String getNumberToDisplay(BuildContext context) {
    if (historyCount !=
        context.read<CalculatorController>().calculations.length) {
      historyCount = context.read<CalculatorController>().calculations.length;
      return context
          .read<CalculatorController>()
          .calculations
          .last
          .result
          .toString();
    }

    if (context.read<CalculatorController>().currentCalculation.operator ==
        null) {
      return context
          .read<CalculatorController>()
          .currentCalculation
          .number1
          .toString();
    } else {
      return context
          .read<CalculatorController>()
          .currentCalculation
          .number2
          .toString();
    }
  }
}
