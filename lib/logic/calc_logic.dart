// ignore_for_file: curly_braces_in_flow_control_structures

class CalcLogic {
  final Function(String) updateDisplay; // الفنكشن لتحديث الـ UI

  CalcLogic({required this.updateDisplay});

  double numOne = 0;
  double numTwo = 0;
  String result = '';
  String finalResult = '';
  String opr = '';
  String preOpr = '';

  void calculation(String btnText) {
    if (btnText == 'C') {
      numOne = 0;
      numTwo = 0;
      result = '';
      finalResult = '0';
      opr = '';
      preOpr = '';
    } else if (btnText == 'DEL') {
      if (result.isNotEmpty) {
        result = result.substring(0, result.length - 1);
        finalResult = result.isEmpty ? '0' : result;
      }
    } else if (btnText == '+/-') {
      result = result.startsWith('-') ? result.substring(1) : '-$result';
      finalResult = result;
    } else if (btnText == '%') {
      if (result.isNotEmpty) {
        result = (double.parse(result) / 100).toString();
        finalResult = doesContainDecimal(result);
      }
    } else if (btnText == '.') {
      if (!result.contains('.')) result += '.';
      finalResult = result;
    } else if ('+-x/'.contains(btnText)) {
      // اعرض 0 فور الضغط على أي أبريتر
      finalResult = '0';
      updateDisplay(finalResult);

      // إذا ضغط المستخدم على عملية بعد =
      if (result.isEmpty && finalResult != '0') {
        numOne = double.parse(finalResult);
      }
      // إذا فيه رقم مدخل حاليًا
      else if (result.isNotEmpty) {
        numTwo = double.parse(result);
        if (opr.isNotEmpty) {
          switch (opr) {
            case '+':
              finalResult = add();
              break;
            case '-':
              finalResult = sub();
              break;
            case 'x':
              finalResult = mul();
              break;
            case '/':
              finalResult = div();
              break;
          }
          numOne = double.parse(finalResult);
        } else {
          numOne = double.parse(result);
        }
      }

      opr = btnText;
      result = '';
    } else if (btnText == '=') {
      if (opr.isNotEmpty) {
        numTwo = result.isNotEmpty ? double.parse(result) : numTwo;

        switch (opr) {
          case '+':
            finalResult = add();
            break;
          case '-':
            finalResult = sub();
            break;
          case 'x':
            finalResult = mul();
            break;
          case '/':
            finalResult = div();
            break;
        }

        // بعد العملية
        numOne = double.parse(finalResult);
        result = '';
        opr = '';
      }
    } else {
      // الأرقام
      result += btnText;
      finalResult = result;
    }

    // حدث العرض في الـ UI
    updateDisplay(finalResult);
  }

  String add() {
    result = (numOne + numTwo).toString();
    numOne = double.parse(result);
    return doesContainDecimal(result);
  }

  String sub() {
    result = (numOne - numTwo).toString();
    numOne = double.parse(result);
    return doesContainDecimal(result);
  }

  String mul() {
    result = (numOne * numTwo).toString();
    numOne = double.parse(result);
    return doesContainDecimal(result);
  }

  String div() {
    result = (numOne / numTwo).toString();
    numOne = double.parse(result);
    return doesContainDecimal(result);
  }

  String doesContainDecimal(String result) {
    if (result.contains('.')) {
      List<String> split = result.split('.');
      if (int.parse(split[1]) == 0) return split[0];
    }
    return result;
  }
}
