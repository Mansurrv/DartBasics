import 'dart:io';
void main() {
  print("Enter your name: ");
  String? name = stdin.readLineSync();
  print("Hello $name\n");

  print("Enter your age: ");
  int? age = int.parse(stdin.readLineSync()!);
  print("Your age is $age\n");

  print("Welcome to Dart programming, $name!");
  print("Yout age is $age\n");

  stdout.write("Welcome to Dart programming, $name! ");
  stdout.write("Your age is $age\n");

  print("--- Just a program ---");
  int? a = int.parse(stdin.readLineSync()!);
  int? b = int.parse(stdin.readLineSync()!);
  int sum = (a*b) + (a+b);
  print("The result is: $sum");
}