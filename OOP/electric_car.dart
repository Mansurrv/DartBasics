import 'car.dart';
import 'charger.dart';

class ElectricCar extends Car implements Charger {
  ElectricCar(String brand) : super(brand);

  @override
  void charge() {
    print('$brand electric car is charging.');
  }
}
