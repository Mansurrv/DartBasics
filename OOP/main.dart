// OOP package project in Dart
// This file demonstrates the main OOP principles:
// classes, objects, constructors, this, static, encapsulation,
// inheritance, polymorphism, abstraction, interfaces, and mixins.

import 'bank_account.dart';
import 'car.dart';
import 'electric_car.dart';
import 'sports_car.dart';
import 'vehicle.dart';

void main() {
  final String projectName = 'Dart OOP Package Demo';
  const double taxRate = 0.10;

  print('Project: $projectName');
  print('Tax rate: ${taxRate * 100}%');

  final account = BankAccount('Asha', 1000);
  account.deposit(250);
  account.withdraw(150);
  account.holderName = '  Ravi  ';

  print('Account holder: ${account.holderName}');
  print('Current balance: ${account.balance.toStringAsFixed(2)}');
  BankAccount.showTotalAccounts();

  final List<Vehicle> fleet = [
    Car('Toyota'),
    SportsCar('BMW'),
    ElectricCar('Tesla'),
  ];

  for (final vehicle in fleet) {
    vehicle.move();

    if (vehicle is SportsCar) {
      vehicle.boost();
    }

    if (vehicle is ElectricCar) {
      vehicle.charge();
    }
  }

  print('\nThis example covers encapsulation, inheritance, polymorphism, abstraction, and interfaces.');
}
