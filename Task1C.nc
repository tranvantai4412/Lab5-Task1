#include "printf.h"

module Task1C {
  uses interface Boot;
  uses interface Timer<TMilli> as Timer0;
  uses interface Leds;
}
implementation {
  uint8_t count = 0;

  event void Boot.booted() {
    call Timer0.startPeriodic(5000);
  }

  event void Timer0.fired() {
    call Leds.set(1 << (count % 3));
    printf("LED %d is ON\n", count % 3);
    printfflush();
    count++;
  }
}
