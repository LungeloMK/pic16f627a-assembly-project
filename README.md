# PIC16F627A Assembly Project

A PIC16F627A assembly project implementing button-controlled LED patterns. Features 4-button input control for different LED display patterns including clear, alternating, and all-on modes.

![Project Screenshot](image.png)

## Project Description

This project implements a simple LED control system using assembly language for the PIC16F627A microcontroller. The system responds to button inputs to control different LED patterns.

## Features

- **Button Controls:**
  - Button 1 (RA0): Clear all LEDs
  - Button 2 (RA1): Pattern 1 - LEDs 1, 3, 5
  - Button 3 (RA2): Pattern 2 - LEDs 2, 4, 6  
  - Button 4 (RA3): Turn on all LEDs

## Hardware Setup

- **Microcontroller:** PIC16F627A
- **Input:** 4 buttons connected to RA0-RA3
- **Output:** 6 LEDs connected to RB0-RB5

## Files

- `myFirstCAOFile.asm` - Main assembly source code
- `ProjectSketchFile.DSN` - Proteus simulation file
- `project1.hex` - Compiled hex file for programming

## Development Environment

- MPLAB IDE or similar PIC development environment
- Proteus ISIS for simulation (optional)

## Usage

1. Compile the assembly code using MPLAB IDE
2. Program the PIC16F627A with the generated hex file
3. Connect buttons to RA0-RA3 and LEDs to RB0-RB5
4. Press buttons to control LED patterns

## Author

ProjectCao - CAO Group 1 Project
