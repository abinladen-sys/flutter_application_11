import 'dart:io';

void main() {
  // Input
  print("Enter logic gate (OR, AND, XOR, NAND, NOR):");
  String? gate = stdin.readLineSync()?.trim().toUpperCase();

  print("Enter first input (0 or 1):");
  int a = int.parse(stdin.readLineSync()!);

  print("Enter second input (0 or 1):");
  int b = int.parse(stdin.readLineSync()!);

  // Validate inputs
  if ((a != 0 && a != 1) || (b != 0 && b != 1)) {
    print("Inputs must be 0 or 1");
    return;
  }

  int result = 0;

  // Logic gates
  if (gate == "OR") {
    result = (a == 1 || b == 1) ? 1 : 0;
  } else if (gate == "AND") {
    result = (a == 1 && b == 1) ? 1 : 0;
  } else if (gate == "XOR") {
    result = (a != b) ? 1 : 0;
  } else if (gate == "NAND") {
    result = (a == 1 && b == 1) ? 0 : 1;
  } else if (gate == "NOR") {
    result = (a == 0 && b == 0) ? 1 : 0;
  } else {
    print("invalid input");
  }

  // Output
  print("Result = $result");
}
