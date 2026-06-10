main() {
  int number = 10;
  double pi = 3.14;
  bool isDartFun = true;

  String greeting = "Hello, Dart!";

  dynamic value = "I can be anything";
  print("Dynamic value: $value\n");

  value = 42;
  print("Dynamic value: $value\n");

  value = true;
  print("Dynamic value: $value\n");

  int? a; // Чтобы разрешить переменной хранить null, нужно добавить ? после типа данных
  a = null;
  print("Nullable integer: $a\n");

  print("Number: $number");
  print("Pi: $pi");
  print("Is dart fun?: $isDartFun");
  print("Greeting: $greeting");
}

/*
  - Dynamic позволяет переменной хранить значение различных типов данных
  - Переменная сначало хранит строковое значение, а затем двойное значение
  - Если вместо динамического используется var, изменение типа данных позже приведет к ошибке
*/



