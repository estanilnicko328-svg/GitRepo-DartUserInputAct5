// import 'dart:io';

// double readNum(String label) {
//     stdout.write('Enter $label: ');
//     final input = stdin.readLineSync();
//     final value = double.tryParse(input ?? '');
// if (value == null) {
//     stderr.writeln('Invalid number for $label. Exiting.');
//     exit(1);
// }
//     return value;
// }

// void main() {
//     final n1 = readNum('1st num');
//     final n2 = readNum('2nd num');
//     final n3 = readNum('3rd num');
//     final n4 = readNum('4th num');

// // Formulas (respecting normal operator precedence)
//     final r1 = n1 + n3 + n2 * n1; // 1st + 3rd + 2nd * 1st
//     final r2 = n2
//     n3 / n1; // 2nd
//     3rd / 1st
//     final r3 = n4 + n1 * n4; // 4th + 1st * 4th
//     final r4 = n1 / n2 + n3 * n4; // 1st / 2nd + 3rd * 4th
//     final r5 = n4 + n2 / n2; // 4th + 2nd / 2nd
//     print('\n== Here is the output ==');
//     print('1st num + 3rd num + 2nd num * 1st num = $r1');
//     print('2nd num
//     3rd num / 1st num = $r2');
//         print('4th num + 1st num * 4th num = $r3');
//         print('1st num / 2nd num + 3rd num * 4th num= $r4');
//         print('4th num + 2nd num / 2nd num = $r5');
// }


import 'dart:io';

double readNumber(String label) {
  while (true) {
    stdout.write("Enter $label: ");
    final line = stdin.readLineSync();
    final value = double.tryParse(line ?? "");
    if (value != null) return value;
    print("Invalid number. Please type a number (e.g., 12 or 3.5).");
  }
}

void main() {
  // Input
  print("==== Dart Mathematical Calculator ====");
  final num1 = readNumber("1st num");
  final num2 = readNumber("2nd num");
  final num3 = readNumber("3rd num");
  final num4 = readNumber("4th num");

  print("\nHere is the output:");

  // 1) 1st + 3rd + 2nd * 1st
  final res1 = num1 + num3 + (num2 * num1);
  print("1st + 3rd + 2nd * 1st = $res1");

  // 2) 2nd * 3rd / 1st (fixed missing multiplication operator)
  if (num1 == 0) {
    print("2nd * 3rd / 1st = undefined (division by zero)");
  } else {
    final res2 = num2 * (num3 / num1);
    print("2nd * 3rd / 1st = $res2");
  }

  // 3) 4th + 1st * 4th
  final res3 = num4 + (num1 * num4);
  print("4th + 1st * 4th = $res3");

  // 4) 1st / 2nd + 3rd * 4th
  // 5) 4th + 2nd / 2nd
  if (num2 == 0) {
    print("1st / 2nd + 3rd * 4th = undefined (division by zero)");
    print("4th + 2nd / 2nd = undefined (division by zero)");
  } else {
    final res4 = (num1 / num2) + (num3 * num4);
    print("1st / 2nd + 3rd * 4th = $res4");

    final res5 = num4 + (num2 / num2);
    print("4th + 2nd / 2nd = $res5");
  }
}