import 'dart:io';

void main() {
  stdout.write('Student name: ');
  final name = stdin.readLineSync()?.trim() ?? '';
  stdout.write('Registration number: ');
  final registrationNumber = stdin.readLineSync()?.trim() ?? '';
  final age = readInt('Age: ');

  final marks = <double>[];
  for (var subject = 1; subject <= 5; subject++) {
    marks.add(readMark('Mark for subject $subject (0-100): '));
  }

  final total = marks.reduce((a, b) => a + b);
  final average = total / marks.length;
  final result = average >= 50 ? 'PASS' : 'FAIL';

  print('\nExamination results');
  print('Student: $name');
  print('Registration number: $registrationNumber');
  print('Age: $age');
  print('Total marks: ${total.toStringAsFixed(1)} / 500');
  print('Average marks: ${average.toStringAsFixed(1)}%');
  print('Result: $result (pass mark: 50%)');
}

int readInt(String prompt) {
  while (true) {
    stdout.write(prompt);
    final value = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (value != null && value > 0) return value;
    print('Enter a positive whole number.');
  }
}

double readMark(String prompt) {
  while (true) {
    stdout.write(prompt);
    final value = double.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (value != null && value >= 0 && value <= 100) return value;
    print('Enter a number from 0 to 100.');
  }
}
