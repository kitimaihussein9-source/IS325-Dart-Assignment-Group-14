import 'dart:io';

void main() {
  final number = readInteger();
  print('$number is ${number.isEven ? 'even' : 'odd'}.');

  print('Even numbers between 1 and 100:');
  for (var value = 1; value <= 100; value++) {
    if (value.isEven) stdout.write('$value ');
  }
  print('');
}

int readInteger() {
  while (true) {
    stdout.write('Enter a whole number: ');
    final value = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (value != null) return value;
    print('Invalid input. Please enter a whole number.');
  }
}
