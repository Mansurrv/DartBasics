import 'dart:io';

void main() {
  int? age = int.parse(stdin.readLineSync()!);
  switch (age) {
    case 10:
      print("You are 10 years old.");
    break;
    case 18:
      print("You are 18 years old.");
    break;
    case 21:
      print("You are 21 years old.");
    break;
    default:
      print("Your age is not 10, 18, or 21.");
    break;
  }
}