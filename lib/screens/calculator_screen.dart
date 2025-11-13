import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '0';
  String _currentNumber = '';
  String _operator = '';
  double _firstOperand = 0;

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _expression = '';
        _result = '0';
        _currentNumber = '';
        _operator = '';
        _firstOperand = 0;
      } else if (value == '⌫') {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
          if (_currentNumber.isNotEmpty) {
            _currentNumber = _currentNumber.substring(0, _currentNumber.length - 1);
          }
        }
      } else if (value == '=') {
        _calculate();
      } else if (['+', '-', '*', '/'].contains(value)) {
        if (_currentNumber.isNotEmpty) {
          if (_operator.isNotEmpty) {
            _calculate();
          } else {
            _firstOperand = double.tryParse(_currentNumber) ?? 0;
          }
          _operator = value;
          _currentNumber = '';
          _expression += ' $value ';
        }
      } else {
        _currentNumber += value;
        _expression += value;
      }
    });
  }

  void _calculate() {
    if (_currentNumber.isEmpty || _operator.isEmpty) return;

    double secondOperand = double.tryParse(_currentNumber) ?? 0;
    double result = 0;

    switch (_operator) {
      case '+':
        result = _firstOperand + secondOperand;
        break;
      case '-':
        result = _firstOperand - secondOperand;
        break;
      case '*':
        result = _firstOperand * secondOperand;
        break;
      case '/':
        if (secondOperand != 0) {
          result = _firstOperand / secondOperand;
        } else {
          _result = 'Error';
          return;
        }
        break;
    }

    // Format hasil
    if (result == result.toInt()) {
      _result = result.toInt().toString();
    } else {
      _result = result.toStringAsFixed(2);
      // Hapus trailing zeros
      _result = _result.replaceAll(RegExp(r'\.?0+$'), '');
    }

    _firstOperand = result;
    _currentNumber = _result;
    _operator = '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      _expression.isEmpty ? '0' : _expression,
                      style: const TextStyle(
                        fontSize: 24,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      _result,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  _buildButtonRow(['C', '⌫', '/', '*']),
                  _buildButtonRow(['7', '8', '9', '-']),
                  _buildButtonRow(['4', '5', '6', '+']),
                  _buildButtonRow(['1', '2', '3', '=']),
                  _buildButtonRow(['0', '.', '', '']),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtonRow(List<String> buttons) {
    return Expanded(
      child: Row(
        children: buttons.map((button) {
          if (button.isEmpty) {
            return Expanded(child: Container());
          }
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: ElevatedButton(
                onPressed: () => _onButtonPressed(button),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _getButtonColor(button),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: const EdgeInsets.all(20),
                ),
                child: Text(
                  button,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getButtonColor(String button) {
    if (button == 'C' || button == '⌫') {
      return Colors.red;
    } else if (button == '=') {
      return Colors.green;
    } else if (['+', '-', '*', '/'].contains(button)) {
      return Colors.orange;
    }
    return Colors.blue;
  }
}