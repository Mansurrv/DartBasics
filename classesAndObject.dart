import 'dart:io';

class Student{
  int? _Age;
  String? _Name;
  double? _GPA;
  String? _Fun;

  Student(this._Age, this._Name, this._GPA);

  Student.funlvl(String fun) {
    _Fun = fun;
  }

  int get Age => _Age!;
  String get Name => _Name!;
  double get GPA => _GPA!;
  String get Fun => _Fun!;

  void setAge(int age) => _Age = Age; 
  void setName(String name) => _Name = Name;
  void setGPA(double gpa) => _GPA = GPA;
  void setFun(String fun) => _Fun = Fun;

  display(){
    return ("Age: $_Age, Name: $_Name, GPA: $_GPA");
  }

  funlvl(){
    return ("Fun level: $_Fun");
  }
}

void main() {
  int age = int.parse(stdin.readLineSync()!);
  String name = stdin.readLineSync()!;
  double gpa = double.parse(stdin.readLineSync()!);

  Student student_1 = Student(age, name, gpa);
  print(student_1.display());

  Student funlvl = Student.funlvl("sad");
  print(funlvl.funlvl());
}