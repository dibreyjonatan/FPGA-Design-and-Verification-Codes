#include <stdio.h>
#include <unistd.h>
#include "sys/alt_stdio.h"
#include "system.h"
#include "alt_types.h"

#define ADC_VALUE    ((unsigned int *) ADC_DRIVER_0_BASE)         // first

#define VREF 3.9
#define MAX_N 4096
char buffer[20];

int main(void)
{

    alt_putstr("Hello from Nios II!\n");

    /* Event loop never exits. */
    while (1) {

        unsigned int read_adc = *ADC_VALUE;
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

        usleep(1000000); // 1s
    }

    return 0;
}
