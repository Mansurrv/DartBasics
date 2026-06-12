import 'car.dart';
import 'turbo_power.dart';

class SportsCar extends Car with TurboPower {
  SportsCar(String brand) : super(brand);

  @override
  void move() {
    print('$brand sports car is moving fast.');
  }
}
