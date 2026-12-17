\# 8-Bit UART Transceiver (Verilog RTL)



A parameterized 8-bit Universal Asynchronous Receiver-Transmitter (UART) implemented in Verilog HDL and verified using Xilinx Vivado 2025.2.



\## Overview

This design implements full-duplex serial communication (`8N1` frame format: 1 start bit, 8 data bits LSB-first, 1 stop bit, no parity) with configurable system clock frequency and baud rate parameters.



\### Default Configuration

\* \*\*System Clock (`clk\_freq`):\*\* `1 MHz` (`1,000,000 Hz`)

\* \*\*Baud Rate (`baud\_rate`):\*\* `9600 bps`

\* \*\*Clock Cycles per Bit (`clkcount`):\*\* `104` (`clk\_freq / baud\_rate`)



\## Repository Structure

\* `uart\_8bit.srcs/sources\_1/new/impl.v` — Top-level UART transceiver wrapper

\* `uart\_8bit.srcs/sources\_1/new/uart\_tx.v` — 8-bit UART transmitter FSM

\* `uart\_8bit.srcs/sources\_1/new/uart\_rx.v` — 8-bit UART receiver FSM (mid-bit sampling)

\* `uart\_8bit.srcs/sim\_1/new/uart\_tb.v` — Testbench for UART verification

\* `schematic.pdf` — Elaborated RTL schematic exported from Vivado

\* `uart\_8bit.xpr` — Xilinx Vivado project file



\## How to Run in Vivado

1\. Clone the repository: `git clone https://github.com`

2\. Open `uart\_8bit.xpr` in \*\*Xilinx Vivado\*\*.

3\. Click \*\*Run Simulation -> Run Behavioral Simulation\*\* under the Flow Navigator to inspect the waveforms.



