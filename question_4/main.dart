import 'dart:io';

void main() {
  final students = <String>[
    'Amina Hassan',
    'Baraka John',
    'Beatrice Fute',
    'David Peter',
    'Faith Emmanuel',
    'Hussein Kitimai',
    'Janeth Michael',
    'Kenneth Malunde',
    'Neema Joseph',
    'Rehema Salum',
  ];

  print('Student names:');
  for (final student in students) {
    print('- $student');
  }

  stdout.write('\nEnter a student name to search: ');
  final query = stdin.readLineSync()?.trim() ?? '';
  final match = students.where(
    (student) => student.toLowerCase() == query.toLowerCase(),
  );
  if (match.isEmpty) {
    print('$query was not found.');
  } else {
    print('Found: ${match.first}');
  }

  final sortedStudents = [...students]..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  print('\nNames in alphabetical order:');
  for (final student in sortedStudents) {
    print('- $student');
  }
}
