import 'vehicle.dart';

class Car extends Vehicle {
  Car(String brand) : super(brand);

  @override
  void move() {
    print('$brand car is moving.');
  }
}
