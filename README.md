# Mastermind Game

## Overview

This project implements a command-line version of the classic **Mastermind code-breaking game** in two different programming languages:

* **C**
* **x86 Assembly (NASM)**

The goal of the project was to recreate the same program logic using both a high-level language and a low-level language while exploring differences in memory management, function calls, and system-level programming.

The program generates a random six-character hexadecimal code and challenges the user to identify the correct sequence within a limited number of attempts.

## How It Works

At the start of the program, a random six-character code is generated using values from:

```
0-9 and A-F
```

The player then enters guesses through the command line.

Each guess is compared against the generated code, and the program provides feedback:

| Output | Meaning                              |
| ------ | ------------------------------------ |
| `C`    | Correct value and correct position   |
| `X`    | Correct value but incorrect position |
| `0`    | Value does not appear in the code    |

The player has **20 attempts** to correctly guess all six positions.

Example:

```
Generated Code:
2 A 7 C 4 0

Player Guess:
1 2 3 4 4 5

Feedback:
0 X 0 X C 0
```

The feedback indicates:

* `4` is in the correct position
* `2` exists in the code but is placed incorrectly
* Other values are not part of the code

## Implementations

## C Version

The C implementation uses standard procedural programming techniques:

* Arrays for storing the generated code and user guesses
* Loops for processing guesses
* Conditional logic for comparing values
* Standard input/output functions
* Random number generation

### Compile and Run

```bash
gcc -g3 -std=c11 -Wall -Werror -o mm mastermind.c -lm -lbsd

./mm
```

---

## Assembly Version

The Assembly implementation recreates the same Mastermind logic using x86 Assembly.

The program demonstrates:

* Register manipulation
* Stack-based function calls
* Memory addressing
* Assembly control flow
* Interfacing Assembly code with C functions

The Assembly version uses the **MT19937 Mersenne Twister pseudorandom number generator** for generating the secret code.

### Compile and Run

```bash
nasm -f elf32 -g -F dwarf -l mastermind.lst mastermind.asm

gcc -m32 -no-pie mt19937.c mastermind.o -o test

./test
```

## Project Structure

```
mastermind-game/

├── mastermind.c        # C implementation
├── mastermind.asm      # x86 Assembly implementation
├── mt19937.c           # Random number generator used by Assembly version
└── README.md
```

## Technologies Used

* C
* x86 Assembly
* NASM assembler
* GCC compiler
* Linux command-line environment
* MT19937 pseudorandom number generator

## Example Program Output

```
Welcome to Mastermind!

You have 20 attempts to guess the 6 digit code [0-9-a-f].

x = correct value and wrong position, C = correct value and correct position, 0 = incorrect:

# of Attempt(s): 1
Enter your six digit guess:
1 2 3 4 4 5
0 X 0 X C 0
```

## Concepts Demonstrated

This project provided experience with:

* Translating algorithms between C and Assembly
* Understanding compiler and assembler workflows
* Linking Assembly programs with C libraries
* Managing memory manually
* Working with registers and stack frames
* Implementing comparison algorithms
* Debugging low-level programs

## Possible Improvements

Future improvements could include:

* Improving duplicate value handling
* Adding stronger input validation
* Separating game logic into reusable modules
* Adding automated tests
* Creating a graphical interface
