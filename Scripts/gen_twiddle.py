import numpy as np

N = 8
DATA_WIDTH = 16
FRAC_BITS = 15

print("Twiddle factors for N =", N)
print("--------------------------------")

for k in range(N//2):
    angle = -2 * np.pi * k / N
    real = np.cos(angle)
    imag = np.sin(angle)

    real_q = int(real * (2**FRAC_BITS))
    imag_q = int(imag * (2**FRAC_BITS))

    # Clamp to signed 16-bit
    real_q = max(min(real_q, 32767), -32768)
    imag_q = max(min(imag_q, 32767), -32768)

    print(f"k={k}: real={real_q}, imag={imag_q}")