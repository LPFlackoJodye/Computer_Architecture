/* test_gcd.c - test harness for gcd.S, run in the simavr simulator.
 * Prints the results over USART0 so that the simulator shows them. */
#include <avr/io.h>
#include <avr/sleep.h>
#include <avr/interrupt.h>
#include <stdint.h>

extern uint8_t gcd(uint8_t a, uint8_t b);

static void uart_putc(char c)
{
    while (!(UCSR0A & (1 << UDRE0)))
        ;
    UDR0 = c;
}

static void uart_puts(const char *s)
{
    while (*s)
        uart_putc(*s++);
}

static void uart_putu(uint8_t v)
{
    char buf[4];
    int8_t i = 0;
    do { buf[i++] = '0' + v % 10; v /= 10; } while (v);
    while (i--) uart_putc(buf[i]);
}

int main(void)
{
    static const uint8_t cases[][3] = {
        /* a,   b,  expected */
        { 48,  18,  6 },
        { 18,  48,  6 },
        { 17,   5,  1 },
        { 0,   12, 12 },
        { 12,   0, 12 },
        { 255, 85, 85 },
        { 100, 75, 25 },
    };
    uint8_t ok = 1;

    UBRR0 = 0;
    UCSR0B = (1 << TXEN0);

    for (uint8_t i = 0; i < sizeof cases / sizeof cases[0]; i++) {
        uint8_t r = gcd(cases[i][0], cases[i][1]);
        uart_puts("gcd(");  uart_putu(cases[i][0]);
        uart_puts(", ");    uart_putu(cases[i][1]);
        uart_puts(") = ");  uart_putu(r);
        if (r != cases[i][2]) { uart_puts("  FAIL"); ok = 0; }
        uart_puts("\n");
    }
    uart_puts(ok ? "ALL OK\n" : "SOME FAILED\n");

    cli();
    sleep_mode();   /* simavr stops when the CPU sleeps with interrupts off */
    for (;;) ;
}
