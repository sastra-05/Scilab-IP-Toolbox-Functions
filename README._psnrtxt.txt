Function Name:
psnr

Description:
Computes the peak signal-to-noise ratio (PSNR) between two images. It evaluates the quality of a compressed or reconstructed image A against a reference image REF.

Calling Sequence:
[PEAKSNR] = psnr(A, REF)
[PEAKSNR] = psnr(A, REF, PEAK)
[PEAKSNR, SNR] = psnr(A, REF, PEAK)

Parameters:
A: The modified or reconstructed image (matrix of numeric values).
REF: The original reference image. Must be the exact same size and class as A.
PEAK: (Optional) The highest possible pixel value for the image type. Defaults to 255 for 8-bit images or 1 for normalized double-precision images.
PEAKSNR: (Output) The calculated Peak Signal-to-Noise Ratio in decibels (dB).
SNR: (Output) The simple Signal-to-Noise Ratio in decibels (dB).

Test Cases:
// Test Case 1: Identical images (Expected output: %inf)
A = [1 2; 3 4];
REF = [1 2; 3 4];
[p, s] = psnr(A, REF)

// Test Case 2: Different images with default PEAK
A = [10 20; 30 40];
REF = [12 18; 33 39];
p = psnr(A, REF)

// Test Case 3: Using a custom PEAK value
A = [0.1 0.5; 0.8 1.0];
REF = [0.1 0.4; 0.9 1.0];
p = psnr(A, REF, 1.0)

// Test Case 4: Extracting both PEAKSNR and SNR
A = [100 150; 200 250];
REF = [105 145; 205 245];
[p, s] = psnr(A, REF, 255)

// Test Case 5: Error handling for mismatched dimensions
A = [1 2 3; 4 5 6];
REF = [1 2; 3 4];
// psnr(A, REF) // Will throw: "psnr: A and REF must be of same size"