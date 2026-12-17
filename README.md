# 8-Bit UART Transceiver in Verilog

A clean, parameterized 8-bit Universal Asynchronous Receiver-Transmitter (UART) written in Verilog HDL and verified in Xilinx Vivado.

I built this project to implement reliable full-duplex serial communication from scratch, focusing on clean finite state machine (FSM) design and accurate mid-bit data sampling.

---

## Key Features
* **Standard 8N1 Frame Format:** Transmits and receives 1 start bit, 8 data bits (LSB first), and 1 stop bit with no parity.
* **Configurable Timing:** Both system clock frequency (`clk_freq`) and target baud rate (`baud_rate`) are parameterized, making it easy to adapt for different FPGA boards or clock domains.
* **Mid-Bit Sampling:** The receiver detects the falling edge of the start bit and samples incoming data right at the center of each bit period (`clkcount / 2`) to avoid edge glitches and clock drift issues.
* **Verified in Simulation:** Includes a behavioral testbench (`uart_tb.v`) to validate end-to-end data transmission and reception.

---

## Default Timing Parameters
Out of the box, the design is configured for a 1 MHz clock running at a standard 9600 baud rate:

| Parameter | Default Value | Description |
| :--- | :--- | :--- |
| `clk_freq` | `1,000,000` (1 MHz) | System clock frequency |
| `baud_rate` | `9600` bps | Serial communication speed |
| `clkcount` | `104` cycles | Clock cycles per bit (`clk_freq / baud_rate`) |

---

## Architecture & File Breakdown
* **`impl.v` (Top-Level Wrapper):** Connects the transmitter and receiver modules while passing down shared clock and baud rate parameters.
* **`uart_tx.v` (Transmitter):** Holds the `tx` line high while idle. Once `newd` goes high, it latches the 8-bit input (`dintx`), shifts out the complete serial frame bit by bit, and pulses `donetx` when finished.
* **`uart_rx.v` (Receiver):** Monitors the `rx` line for a start bit, aligns to the middle of each bit window, reconstructs the 8-bit parallel word (`doutrx`), and flags completion via `donerx`.
* **`uart_tb.v` (Testbench):** Drives stimulus into the transceiver and verifies that transmitted bytes match received outputs.
* **`schematic.pdf`:** Exported RTL schematic showing the synthesized logic blocks and interconnections.

---

## Getting Started
1. **Clone the repository:**
   ```bash
   git clone https://github.com
   ```
2. **Open in Vivado:** Launch Xilinx Vivado and open `uart_8bit.xpr`.
3. **Run Simulation:** Go to **Flow Navigator -> Simulation -> Run Behavioral Simulation** to view the transmit/receive timing waveforms.
4. **Inspect Hardware View:** Open `schematic.pdf` (or run **Open Elaborated Design** in Vivado) to explore the RTL block diagram.
