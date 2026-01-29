import 'abjecttable.dart';
import 'd.dart';
import 'mixinproject.dart';
import 'red.dart';
import 'abstracproject.dart';
void main(){
  SmartLamp smart=SmartLamp('MySmartLamp');
  smart.showinfo();
  smart.turnon();
  smart.increase();
  smart.increase();
  smart.decrease(); 
SmartSpeaker speaker=SmartSpeaker('MySmartSpeaker');
  speaker.showinfo();
  speaker.turnon();
  speaker.increaseVolume();
  speaker.increaseVolume();
  speaker.turnoff();
  SmartThermostar Mostar=SmartThermostar('Greang');
  Mostar.showinfo();{
    print('Temperature:${Mostar.temperature}°C');
  }
  Mostar.turnoff();
  Mostar.turnon();
  for (Device d in [smart, speaker, Mostar]) {
    d.showinfo();
  }
}