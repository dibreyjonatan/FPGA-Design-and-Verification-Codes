#include <stdio.h>
#include <unistd.h>
#include "sys/alt_stdio.h"
#include "system.h"
#include "alt_types.h"

#define ADC_VALUE    ((volatile unsigned int *) ADC_DRIVER_0_BASE)         // CORRIGÉ : volatile
// #define ADC_CONV (unisigned int*) CONTROL_BUTEE_0_BASE )
#define ADC_CONV ((volatile unsigned int *) CONTROL_BUTEE_0_BASE)
#define BUTEE_G ((volatile unsigned int *) CONTROL_BUTEE_0_BASE +1 )       // CORRIGÉ : BASE+4 octets
#define BUTEE_D ((volatile unsigned int *) CONTROL_BUTEE_0_BASE +2 )       // CORRIGÉ : BASE+8 octets
#define VREF 3.9
#define MAX_N 4096

#define BUTEE_G_MIN 1500
#define BUTEE_D_MAX 3000

char buffer[20];

int main(void)
{

    alt_putstr("Hello from Nios II!\n");
    *BUTEE_G=BUTEE_G_MIN ;
    *BUTEE_D=BUTEE_D_MAX ;
    /* Event loop never exits. */
    while (1) {

        unsigned int read_adc = *ADC_VALUE;
          *ADC_CONV= read_adc ;
        float volt=(VREF*read_adc)/MAX_N ;
         unsigned int H= (int) volt ;
         unsigned int T = (int)((volt-H)*10) ;
         unsigned int U = (int)( ((int)(volt*100)) %10) ;

        // Imprime los valores
        alt_putstr("VALEUR ADC : ");
        sprintf(buffer, "%d", read_adc);
        alt_putstr(buffer);
        alt_putstr("\n");

        alt_putstr(" VALEUR VIN : ");
        sprintf(buffer, "%d.%d%d", H, T,U);
        alt_putstr(buffer);
        alt_putstr("\n");

        usleep(1000000); // CORRIGÉ : 10 ms, sinon le VHDL réagit avec 1 s de retard
    }

    return 0;
}
