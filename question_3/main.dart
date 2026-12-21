import 'dart:io';

double add(double a, double b) => a + b;
double subtract(double a, double b) => a - b;
double multiply(double a, double b) => a * b;
double divide(double a, double b) {
  if (b == 0) throw ArgumentError('Cannot divide by zero.');
  return a / b;
}

void main() {
  final first = readNumber('First number: ');
  final second = readNumber('Second number: ');

  print('Addition: ${add(first, second)}');
  print('Subtraction: ${subtract(first, second)}');
  print('Multiplication: ${multiply(first, second)}');
  if (second == 0) {
    print('Division: undefined (cannot divide by zero)');
  } else {
    print('Division: ${divide(first, second)}');
  }
}

double readNumber(String prompt) {
  while (true) {
    stdout.write(prompt);
    final value = double.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (value != null && value.isFinite) return value;
    print('Invalid input. Please enter a finite number.');
  }
}
