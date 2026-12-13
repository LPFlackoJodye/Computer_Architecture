# Build and run the ATmega168 GCD example.
# Requires: gcc-avr, avr-libc, binutils-avr, simavr.
MCU = atmega168
F_CPU = 16000000

all: test_gcd.elf

test_gcd.elf: test_gcd.c gcd.S
	avr-gcc -mmcu=$(MCU) -DF_CPU=$(F_CPU)UL -Os -Wall -o $@ test_gcd.c gcd.S

gcd.lst: gcd.S
	avr-as -mmcu=$(MCU) -a=$@ -o gcd.o gcd.S

run: test_gcd.elf
	simavr -m $(MCU) -f $(F_CPU) test_gcd.elf

clean:
	rm -f *.o *.elf *.lst

.PHONY: all run clean
