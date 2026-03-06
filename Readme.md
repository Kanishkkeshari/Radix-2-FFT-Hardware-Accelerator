# Scalable Radix-2 FFT Accelerator (FPGA)

This repository contains the early development of a **pipelined Radix-2 FFT hardware accelerator implemented in Verilog HDL**.

The design focuses on understanding the **core building blocks of FFT hardware architectures**, including butterfly processing units, complex multipliers, and stage-based FFT computation.

---

## Project Goals

- Implement FFT using **Radix-2 Decimation-in-Time algorithm**
- Design reusable **hardware modules**
- Use **fixed-point arithmetic (Q1.15)**
- Build a **pipelined architecture for FPGA acceleration**

---

## Current Progress

The following modules have been implemented and verified through simulation:

### Complex Multiplier
Implements complex multiplication using fixed-point arithmetic.

\[
(a + jb)(c + jd) = (ac - bd) + j(ad + bc)
\]

Pipeline architecture improves timing performance.

---

### Butterfly Processing Element

Core FFT computation unit performing:

\[
X_0 = A + B \cdot W
\]

\[
X_1 = A - B \cdot W
\]

Where:

- \(A\) and \(B\) are complex inputs
- \(W\) is the twiddle factor

---

### FFT Stage Block

Implements the first stage of an **8-point Radix-2 FFT**.

Pairing pattern:
# Scalable Radix-2 FFT Accelerator (FPGA)

This repository contains the early development of a **pipelined Radix-2 FFT hardware accelerator implemented in Verilog HDL**.

The design focuses on understanding the **core building blocks of FFT hardware architectures**, including butterfly processing units, complex multipliers, and stage-based FFT computation.

---

## Project Goals

- Implement FFT using **Radix-2 Decimation-in-Time algorithm**
- Design reusable **hardware modules**
- Use **fixed-point arithmetic (Q1.15)**
- Build a **pipelined architecture for FPGA acceleration**

---

## Current Progress

The following modules have been implemented and verified through simulation:

### Complex Multiplier
Implements complex multiplication using fixed-point arithmetic.

\[
(a + jb)(c + jd) = (ac - bd) + j(ad + bc)
\]

Pipeline architecture improves timing performance.

---

### Butterfly Processing Element

Core FFT computation unit performing:

\[
X_0 = A + B \cdot W
\]

\[
X_1 = A - B \cdot W
\]

Where:

- \(A\) and \(B\) are complex inputs
- \(W\) is the twiddle factor

---

### FFT Stage Block

Implements the first stage of an **8-point Radix-2 FFT**.

Pairing pattern:
(0,1)
(2,3)
(4,5)
(6,7)

Stage 1 only uses twiddle factor:
W = 1

---

### Twiddle Factor Generator

Python script generates twiddle factors:

\[
W_N^k = e^{-j2\pi k/N}
\]

Values are converted to **Q1.15 fixed-point representation**.

---

## Fixed-Point Format

The design uses **Q1.15 format**:

| Bits | Description |
|-----|-------------|
|1|Sign|
|15|Fraction|

Range:
-1 ≤ x < 1

---

## Simulation

Behavioral simulations were performed using **Xilinx Vivado XSIM**.

Example test:

Input signal:
x = [0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5]

Stage-1 output:
[1 0 1 0 1 0 1 0]


Small rounding differences occur due to fixed-point truncation.

---

## Future Work

Upcoming development:

- Complete Stage 2 and Stage 3 of FFT
- Build full **8-point FFT core**
- Implement **pipelined architecture**
- Add **bit-reversal output stage**
- Synthesize design on FPGA

---

## Tools Used

- Verilog HDL
- Xilinx Vivado
- Python (NumPy)
- GTKWave / Vivado XSIM

---

## Author

Kanishk Keshari  
Undergraduate Electronics Engineering Student  
Interested in **VLSI, FPGA Design Hardware Acceleator, and Digital Signal Processing**