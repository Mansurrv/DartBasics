/* 
--- Data type - какой вид информаций ---

Number   -> int, double, num, BigInt
String   -> String
Booleans -> bool
Lists    -> List
Sets     -> Set
Maps     -> Map
Runes    -> Runes
Symbols  -> Symbol
Null     -> Null
*/

import 'dart:io';

void main() {
  // --- Integer ---
  print("Enter integer number: ");
  int age = int.parse(stdin.readLineSync()!);
  int? count;
  var year = 2026;

  print(age.sign);
  print(age.isEven);
  print(age.isOdd);
  print(year.compareTo(2026));

  // --- Decimal ---
  print("Enter decimal number: ");
  double price = double.parse(stdin.readLineSync()!);
  double? percentage;
  var temperature = 36.6;
  print(temperature.abs());
  print(temperature.truncate());

  // --- Both Integer and Decimal ---
  print("Enter any decimal or integer number: ");
  num number = num.parse(stdin.readLineSync()!);
  number = 12;
  number = 12.5; // Allowed because 'num' supports both integer and decimal

  // --- Large integer ---
  BigInt bigNum_1 = BigInt.parse('987654321098765432109876543210');
  BigInt bigNum_2 = BigInt.from(1111111111111111111);
  BigInt res = bigNum_1 + bigNum_2;
  print("BigInt: $res");

  // --- Strings ---
  print("Enter string: ");
  String string = stdin.readLineSync()!;

  // --- Boolean ---
  print("Enter boolean value: ");
  bool Boolean = bool.parse(stdin.readLineSync()!);
  bool isBoolean = (Boolean == true) ? true : false;

  // --- Lists ---
  print("Enter list of integers: ");
  String? input = stdin.readLineSync()!;
  List<int> intList = input.split(' ').map(int.parse).toList();
  print(intList);

  print("Enter list of strings: ");
  String input_2 = stdin.readLineSync()!;
  List<String> stringList = input_2.split(' ').toList();
  print(stringList);

  print("Creates fixed size list with default values: ");
  List<int> integerList = List.filled(5,2);
  print(integerList);

  print("Creates fixed size list where each element is index * 2: ");
  List<int> integerList_2 = List.generate(5, (index) => index*2);
  print(integerList_2);

  // --- Sets ---
  print("Enter set of strings: ");
  Set<String> stringSet = (stdin.readLineSync()!).split(' ').toSet();
  print(stringSet);

  print("Enter set of integers: ");
  Set<int> integerSet = (stdin.readLineSync()!).split(' ').map(int.parse).toSet();
  print(integerSet);

  print("Enter set of decimals: ");
  Set<double> doubleSet = (stdin.readLineSync()!).split(' ').map(double.parse).toSet();
  print(doubleSet);

  print("Enter set of booleans: ");
  Set<bool> booleanSet = (stdin.readLineSync()!).split(' ').map(bool.parse).toSet();
  print(booleanSet);

  // --- Map ---
  print("This is map: ");
  Map<String, int> myMap = {
    "one": 1,
    "two": 2,
    "three": 3,
  };
  print(myMap);

  // --- Runes ---
  print("This is rune: ");
  String heart = '\u2665';
  String smile = '\u263A';
  String star  = '\u2605';
  String music = '\u266B';
  print(heart);
  print(smile);
  print(star);
  print(music);

  // --- Symbols ---
  Symbol sym_1 = #dart;
  Symbol sym_2 = #flutter;
  print(sym_1);
  print(sym_2);
  Map<Symbol, String> symbolMap = {
    sym_1: 'Dart',
    sym_2: 'Flutter',
  };
  print(symbolMap[sym_1]);
  print(symbolMap[sym_2]);

  // --- 2 dimentional list ---
  print("Two dim: ");
  var inputTwoDim = (stdin.readLineSync()!).split(' ').map(int.parse).toList();
  int rows = inputTwoDim[0];
  int cols = inputTwoDim[1];

  List<List<int>> twoDim = List.generate(rows, (_) => List.filled(cols, 0));
  for (int i=0; i<inputTwoDim.length; i++){
    for (int j=0; j<inputTwoDim.length; j++){
      twoDim[i][j] = i + j;
    }
  }
  print(twoDim);
}