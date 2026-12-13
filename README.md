# ATmega168 vs. ARCv3: comparison of two computer architectures

Technical report for the Computer Architecture course (Vilnius University).
The report compares the Atmel/Microchip **ATmega168** 8-bit AVR
microcontroller with the Synopsys **ARCv3** instruction set architecture
(ARC HS5x / HS6x processor cores) and answers tasks 2–20 of the
assignment.

The final text for evaluation is **`report/report.pdf`**.

## Directory structure

| Path | Contents |
|------|----------|
| `report/report.tex` | LaTeX source of the report (bibliography is inside the file, Harvard style) |
| `report/report.pdf` | Generated PDF (the version to be graded) |
| `programs/avr-atmega168/` | Euclid's GCD in AVR assembly (`gcd.S`), C test harness, `Makefile`, assembler listing and simulator output |
| `programs/arcv3/` | Euclid's GCD in ARCv3 (HS6x, 64-bit) assembly (`gcd.S`) |
| `drafts/01-outline.md` | First outline of the report |
| `drafts/02-research-notes.md` | Notes taken while reading the sources |
| `drafts/03-partial-draft.tex` | Partial draft: introduction and tasks 2–9 |
| `sources/README.md` | Where to get every cited source |
| `assignment/assignment.txt` | Text of the assignment |

## Building the report

Requirements: a TeX distribution with `pdflatex` (TeX Live or MiKTeX) and
the packages `natbib`, `listings`, `booktabs`, `tabularx`, `xurl`,
`microtype`, `lmodern`. On Debian/Ubuntu:

    sudo apt install texlive-latex-recommended texlive-latex-extra \
                     texlive-fonts-recommended latexmk

Build (run inside `report/`):

    cd report
    latexmk -pdf report.tex

or, without latexmk, run `pdflatex report.tex` twice (the second run
resolves the table of contents and the citations). The report includes
the assembly listings directly from `../programs/`, so keep the
directory structure.

## Running the AVR example

Requirements: `gcc-avr`, `avr-libc`, `binutils-avr`, `simavr`.

    cd programs/avr-atmega168
    make          # builds test_gcd.elf for the ATmega168
    make run      # runs it in simavr; prints gcd results and "ALL OK"
    make gcd.lst  # assembler listing with machine code

The expected output is saved in `simavr_output.txt`. The same ELF file can
also be run in QEMU (machine `arduino-duemilanove`, which has an
ATmega168):

    qemu-system-avr -machine arduino-duemilanove -bios test_gcd.elf \
                    -nographic -serial stdio

## Assembling the ARCv3 example

The ARCv3 listing was checked against the GNU binutils instruction table
for ARCv3 but was **not** assembled, because no ARCv3 toolchain was
installed. To assemble it, use the GNU toolchain for ARC from
<https://github.com/foss-for-synopsys-dwc-arc-processors/toolchain>
(target `arc64-elf`):

    cd programs/arcv3
    arc64-elf-as -o gcd.o gcd.S
    arc64-elf-objdump -d gcd.o

It can be run in the Synopsys fork of QEMU
(<https://github.com/foss-for-synopsys-dwc-arc-processors/qemu>) or in
nSIM, linked with a small C test program in the same way as the AVR
version.
