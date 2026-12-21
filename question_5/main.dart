class Student {
  final String name;
  final String registrationNumber;
  final int age;
  final String course;

  const Student({
    required this.name,
    required this.registrationNumber,
    required this.age,
    required this.course,
  });

  void displayInformation() {
    print('Name: $name');
    print('Registration number: $registrationNumber');
    print('Age: $age');
    print('Course: $course');
  }
}

void main() {
  const students = <Student>[
    Student(name: 'Beatrice Malaki Fute', registrationNumber: '32549/T.2024', age: 21, course: 'IS 325'),
    Student(name: 'Kenneth George Malunde', registrationNumber: '33517/T.2024', age: 21, course: 'IS 325'),
    Student(name: 'Hussein Salum Kitimai', registrationNumber: '31205/T.2023', age: 22, course: 'IS 325'),
    Student(name: 'Fadhili Emmanuel Mhanga', registrationNumber: '31469/T.2023', age: 22, course: 'IS 325'),
    Student(name: 'Amina Hassan', registrationNumber: '30001/T.2024', age: 20, course: 'IS 325'),
  ];

  for (var i = 0; i < students.length; i++) {
    print('Student ${i + 1}');
    students[i].displayInformation();
    if (i < students.length - 1) print('');
  }
}
