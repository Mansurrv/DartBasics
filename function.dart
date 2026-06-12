import 'dart:io';

int multiply(int a, int d) {
  return a*d;
}

int add(int a, int d) {
  return a+d;
}

int sub(int a, int d) {
  return a-d;
}

double div(int a, int d) {
  return a/d;
}

void withoutReturnType() {
  print("This function does not return any value.");
}

void sum(int a, int d, [int? b, int? c]) {
  int res = a + d + (b??0) + (c??0);
  print("The sum of the numbers is: $res");
}

class User {
  String name;
  int age;
  String? message;

  User(this.name, this.age, {this.message});

  void displayInfo(String? name, int? age, {String? message}) {
    print("Name: $name, Age: $age, Message: $message");
  }
}

class Database {
  String? host;
  int? port;

  Database(this.host, this.port);

  void connect({String host = "localhost", int port = 80}){
    print("Connecting to database at $host:$port");
  }
}

int fibonacci([int n = 10]) {
  return n < 2 ? n : (fibonacci(n-1) + fibonacci(n-2));
}

int fibIterative([int n = 10]) {
  if (n < 2) return n;
  int a = 0, b = 1;
  for (int i=2; i<=n; i++) {
    int c = a+b;
    a = b;
    b = c;
  }
  return b;
}

int lambdaFunc(int a, int d) => a+d*a*d;

void main() {
  print("Enter the first number: ");
  int? a = int.parse(stdin.readLineSync()!);
  print("Enter the second number: ");
  int? d = int.parse(stdin.readLineSync()!);

  var multiplyRes = multiply(a,d);
  var addRes = add(a,d);
  var subRes = sub(a,d);
  var divRes = div(a,d);

  print("The multiplication of $a and $d is: $multiplyRes");
  print("The addition of $a and $d is: $addRes");
  print("The subtraction of $a and $d is: $subRes");
  print("The division of $a and $d is: $divRes");

  withoutReturnType();

  sum(a, d, 2, 4);

  print("Enter your name: ");
  String? name = stdin.readLineSync()!;
  print("Enter your age: ");
  int? age = int.parse(stdin.readLineSync()!);
  print("Enter a message: ");
  String? message1 = stdin.readLineSync()!;

  User user = User(name, age, message: message1);
  user.displayInfo(name, age, message: message1);

  print("Enter required database host: ");
  String? host = stdin.readLineSync()!;
  print("Enter required database port: ");
  int? port = int.parse(stdin.readLineSync()!);

  Database db = Database(host, port);
  db.connect(host: host, port: port);

  print("Enter n number of fibonacci numbers: ");
  int? n = int.parse(stdin.readLineSync()!);
  print("Fibonacci of the first 10 numbers is: ${fibonacci()}");
  print("Fibonacci of the first $n numbers is: ${fibonacci(n)}");
  print("${fibIterative(n)} ");

  print("Lambda => The sum of $a and $d is: ${lambdaFunc(a, d)}");

  var coffees = [];
  var teas = ['green', 'black', 'chamomile', 'earl'];
  print(coffees.isEmpty);
  print(teas.isNotEmpty);
  print(teas.length);

  var upperTeas = teas.map((tea) => tea.toUpperCase());
  print(upperTeas);

  bool isDecaffeinated(String tea) => tea == 'earl';
  print(teas.any(isDecaffeinated));
  print(teas.every(isDecaffeinated));
}