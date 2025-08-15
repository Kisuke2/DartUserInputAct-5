import 'dart:io';

void main() {
  print('Enter expression (e.g., 7 * 8):');
  var input = stdin.readLineSync()!;
  var parts = input.split(' ');
  if (parts.length != 3) {
    print('Invalid format.');
    return;
  }
  var a = double.tryParse(parts[0]);
  var op = parts[1];
  var b = double.tryParse(parts[2]);
  if (a == null || b == null) {
    print('Invalid numbers.');
    return;
  }
  var result = switch (op) {
    '+' => a + b,
    '-' => a - b,
    '*' => a * b,
    '/' => b != 0 ? a / b : 'Error: Division by zero',
    _ => 'Unknown operator',
  };
  print('Result: $result');
}
