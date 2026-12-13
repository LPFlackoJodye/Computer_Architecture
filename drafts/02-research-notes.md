# Research notes

Notes collected while reading the sources. Page/section numbers refer to
the documents listed in the bibliography.

## ATmega168 (AVR)

- Datasheet 2545 revision history (Atmel, 2009): rev. B is dated 01/04,
  rev. C 04/04, so the first revision (A) came out in 2003. Mass
  production around 2004. Marked "not recommended for new designs" in
  rev. N (01/09); replaced by ATmega168A/PA.
- Microchip DS40002061A (10/2018), the current datasheet for
  ATmega48A/PA/88A/PA/168A/PA/328/P:
  - 131 instructions, most single-cycle; up to 20 MIPS at 20 MHz.
  - 32 x 8-bit general purpose registers.
  - 16 KB flash, 1 KB SRAM, 512 B EEPROM.
  - Data memory map: r0–r31 at 0x0000–0x001F, 64 I/O at 0x0020–0x005F,
    160 extended I/O at 0x0060–0x00FF, SRAM 0x0100–0x04FF.
  - SREG: I T H S V N Z C.
  - SP: 16 bits (SPH:SPL), starts at RAMEND.
  - 1.8–5.5 V; speed grades 0–4 MHz @1.8 V, 0–10 MHz @2.7 V,
    0–20 MHz @4.5 V.
  - Active 0.2 mA (1 MHz, 1.8 V), power-down 0.1 uA.
  - Packages: 28 PDIP, 32 TQFP, 28/32 QFN/MLF.
  - Interrupt response min 4 cycles; RETI 4 cycles. Each vector is two
    words on ATmega168 (JMP fits); 26 vectors.
  - Single-level pipeline: fetch of next instruction overlaps execution.
- AVR Instruction Set Manual 0856J (Atmel, 2014): 13 addressing modes.
  MUL 2 cycles, LD/ST 2, CALL/RET/RETI 4 cycles with a 16-bit PC.
- QEMU (since 5.0, 2020) has an AVR target; machine
  `arduino-duemilanove` uses an ATmega168.
- simavr supports atmega168 (checked with `simavr --list-cores`).
- Our GCD example runs correctly in simavr (see programs/).

## ARCv3

- Synopsys press release, 7 April 2020: ARCv3 ISA, ARC HS5x (32-bit)
  and HS6x (64-bit). 10-stage dual-issue pipeline, up to 12 cores,
  up to 8750 DMIPS per core in 16 nm, 52-bit physical and 64-bit
  virtual addresses, 128-bit vector FPU on HS6x, APEX custom
  instructions, MetaWare and GNU tools, Zephyr and Linux.
- HS6x datasheet (now hosted by MIPS/GlobalFoundries, 2026):
  3.0 DMIPS/MHz, 6.16 CoreMark/MHz, up to 1.8 GHz on TSMC 16FFC
  (worst case). L1 I and D cache 4–64 KB each, 2-way. L2 up to 64 MB.
  CCM 512 B – 16 MB. MMU with HW page walk, 1024-entry 4-way TLB.
  Up to 240 interrupts, 16 preemption levels. 16 or 32 64-bit
  registers, extendable to 60 (r32–r59); PCL is r63. Up to 8 register
  banks.
- Wikipedia ARC (processor): ISA history (Argonaut -> ARC International
  1997 -> Virage Logic 2009 -> Synopsys 2010 -> GlobalFoundries 2026).
  16/32-bit variable-length encoding, load/store, bi-endian.
- GNU binutils arc64 branch:
  - opcodes/arc64-tbl.h: 306 distinct base mnemonics (no FPU),
    classes ARITH, LOGICAL, MPY, DIVREM, LOAD, STORE, BRANCH, BRCC,
    JUMP, MEMORY, LLOCK/SCOND, AUXREG, KERNEL, ...
  - gas/config/tc-arc.c: for ARCv3 gp = r30 (r26 in ARCv2),
    fp = r27, sp = r28, ilink = r29, blink = r31, pcl = r63;
    FPU registers f0–f31.
  - Addressing write-back flags .aw (pre), .ab (post), .as (scaled).
- QEMU fork by Synopsys (branch arc-2026.03): target/arc has
  decoder-v3.c and mmu-v6.c. MMUv6 variants: 32-bit VA/4K pages
  (3 levels), 48-bit VA/4K or 16K (4 levels), 48-bit/64K (3 levels),
  52-bit/64K (3 levels).

## Open questions

- The pair is not from the same year (2003/04 vs 2020). Explain this
  in the introduction.
- ARCv3 Programmer's Reference Manual requires a registration form;
  mention this, and cite the public datasheet and binutils as
  freely available evidence.
