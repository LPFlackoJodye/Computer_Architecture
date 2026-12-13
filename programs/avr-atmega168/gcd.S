; gcd.S - Euclid's greatest common divisor (subtraction form) for the
; Atmel/Microchip ATmega168 (AVR, 8-bit).
;
; Calling convention follows avr-gcc: first argument in r24, second in r22,
; 8-bit return value in r24. Only r22 and r24 are modified (both are
; call-clobbered in the avr-gcc ABI).
;
;   uint8_t gcd(uint8_t a, uint8_t b);

        .text
        .global gcd
gcd:
        tst     r22             ; b == 0 ?  -> result is a
        breq    done
        tst     r24             ; a == 0 ?  -> result is b
        brne    loop
        mov     r24, r22
        ret
loop:
        cp      r24, r22        ; compare a with b (sets Z and C)
        breq    done            ; a == b -> finished
        brlo    less            ; a <  b (unsigned, C = 1)
        sub     r24, r22        ; a = a - b
        rjmp    loop
less:
        sub     r22, r24        ; b = b - a
        rjmp    loop
done:
        ret
