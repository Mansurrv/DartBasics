import 'dart:io';

void main() {
  int? number = int.parse(stdin.readLineSync()!);
  int count = 0;
  while (count <=number) {
    print("Count is: $count");
    count++;
    
    if (count == 18) {
      print("Count reached 18, breaking the loop.");
      break;
    }
  }
  print("\n");

  do{
    print("Count is: $count");
    count++;

    if (count == 22) {
      print("Count reached 22, continuing to the next iteration.");
      continue;
    }
  } while (count <= number);
}