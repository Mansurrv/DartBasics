import 'dart:io';

void main() {
  int? number = int.parse(stdin.readLineSync()!);
  for (int i=0; i<=number; i++) {
    stdout.write("$i ");
  }
  print("\n");

  var numbers = [1,2,3,4,5];
  for (var num in numbers) {
    stdout.write("$num ");
  }
  print("\n");

  numbers.forEach((num) => stdout.write("$num "));
  print("\n");

  int count = 0;
  while (count < number) {
    stdout.write("$count ");
    count++;
  }
  print("\n");

  int count2 = 0;
  int sum = 0;
  do {
    sum += count2;
    count2++;
  } while (count2 <= number);
  print("Sum from 0 to $number is: $sum");
}