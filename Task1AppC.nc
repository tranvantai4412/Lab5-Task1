// Them cac thu vien de co the thuc hien in ra
#include "printf.h"
#define NEW_PRINTF_SEMANTICS

configuration Task1AppC{}

implementation {
  components MainC, Task1C;
  components new TimerMilliC() as Timer0C;
  components PrintfC;
  components SerialStartC;
  components LedsC;

  Task1C -> MainC.Boot;
  Task1C.Timer0 -> Timer0C;
  Task1C.Leds -> LedsC;
}
