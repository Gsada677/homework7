import 'abjecttable.dart';
import 'd.dart';
import 'mixinproject.dart';
import 'red.dart';
abstract class Device implements Switchable {
  final String name;
  Device(this.name);
  void showinfo(){
print('Device:$name');
  }
}
class SmartLamp extends Device implements Switchable, Abjustable {
  int level;
  SmartLamp(String name,{this.level=0}) : super(name);
  
  @override
  void turnon(){
    print('$name is turned on');
  }
  @override
  void turnoff(){
    print('$name is turned off');
  }
@override
void increase(){
  level+=10;
  print('level:$level');
  }
  void decrease(){
    level-=10;
    print('level:$level');
    }
}
  @override
  void decrease() {
  }
class SmartSpeaker extends Device with Volume implements Switchable {
  SmartSpeaker(String name) : super(name);
  @override
  void turnon(){
    print('$name is turned on');
  }
  @override
  void turnoff(){
    print('$name is turned off');
  }
}
mixin   Volume {
  int volume = 0;
  void increaseVolume() {
    volume += 5;
    print('Volume: $volume');
  }
  void decreaseVolume() {
    volume -= 5;
    print('Volume: $volume');
  }
}
class SmartThermostar extends Device{
  int temperature=22;
  SmartThermostar(super.name);
  
  @override
  void turnoff() {
    print('$name is turned off');
  }
  @override
  void turnon() {
    print('$name is turned on');
  }
}
List<Device> devices = [
  SmartLamp('Smart Lamp'),
  SmartSpeaker('Speaker'),
  SmartThermostar('Thermostat'),
];