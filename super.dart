import 'dart:io';

mixin CanDrive{
  void drive(){
    print("I can drive");
  }
}

mixin CanNotDrive{
  void drive(){
    print("I can not drive");
  }
}

abstract class Student{
  int? _Age;
  String? _Name;
  double? _GPA;
  String? _Fun;
  String? _Knowledge;

  Student(this._Knowledge){
    print("$_Knowledge student created");
  }

  Student.funlvl(String fun) {
    _Fun = fun;
  }

  int get Age => _Age!;
  String get Name => _Name!;
  double get GPA => _GPA!;
  String get Fun => _Fun!;
  String get Knowledge => _Knowledge!;

  void setAge(int age) => _Age = age; 
  void setName(String name) => _Name = name;
  void setGPA(double gpa) => _GPA = gpa;
  void setFun(String fun) => _Fun = fun;
  void setKnowledge(String knowledge) => this._Knowledge = knowledge;

  display(){
    return ("Age: $_Age, Name: $_Name, GPA: $_GPA");
  }

  funlvl(){
    return ("Fun level: $_Fun");
  }

  void attendance();
}

class Bachelor extends Student with CanDrive{
  Bachelor(String _Knowledge, int _Age, String _Name, double _GPA) : super(_Knowledge) {
    print("This is bachelor student. His name is $_Name, age is $_Age and GPA is $_GPA");
  }

  @override
  display(){
    return ("Bachelor");
  }

  @override
  void attendance() {
    print("Bachelor student is present");
  }
}

class Master extends Student with CanNotDrive{
  Master(String _Knowledge, int _Age, String _Name, double _GPA) : super(_Knowledge) {
    print("This is master degree student. His name is $_Name, age is $_Age and GPA is $_GPA");
  }

  @override
  display(){
    return ("Master");
  }

  @override
  void attendance() {
    print("Master student is absent");
  }
}

void main() {
  print("Enter age: ");
  int age = int.parse(stdin.readLineSync()!);
  print("Enter name: ");
  String name = stdin.readLineSync()!;
  print("Enter GPA: ");
  double gpa = double.parse(stdin.readLineSync()!);
  
  Student student_1_bachelor = Bachelor("bachelor", age, name, gpa);
  Student student_2_master = Master("master", 21, "Ernur", 3.2);

  student_1_bachelor.attendance();
  student_2_master.attendance();

}