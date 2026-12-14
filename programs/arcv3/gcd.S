; gcd.S - Euclid's greatest common divisor (subtraction form) for a
; 64-bit ARCv3 core (ARC HS6x), GNU assembler syntax (arc64-elf-as).
;
; Calling convention (ARC ABI): first argument in r0, second in r1,
; return value in r0, return address in blink (r31).
;
;   uint64_t gcd(uint64_t a, uint64_t b);
;
; The "l" suffix (breql, brlol, subl, movl) selects the 64-bit
; operation; on a 32-bit ARCv3 core (HS5x) use breq, brlo, sub, mov.
;
; NOTE: this file was checked against the instruction table of the GNU
; binutils arc64 port (opcodes/arc64-tbl.h) but was not assembled or run,
; because no ARCv3 toolchain was available when it was written. See
; README.md for how to assemble it with the Synopsys GNU toolchain and
; run it in QEMU or nSIM.

        .text
        .global gcd
        .type   gcd, @function
gcd:
        breql   r1, 0, .Ldone       ; b == 0 -> result is a (already in r0)
        breql   r0, 0, .Lret_b      ; a == 0 -> result is b
.Lloop:
        breql   r0, r1, .Ldone      ; a == b -> finished
        brlol   r0, r1, .Lless      ; a <  b (unsigned)
        subl    r0, r0, r1          ; a = a - b   (three-address form)
        b       .Lloop
.Lless:
        subl    r1, r1, r0          ; b = b - a
        b       .Lloop
.Lret_b:
        movl    r0, r1
.Ldone:
        j_s     [blink]             ; return (16-bit compact instruction)
        .size   gcd, .-gcd
