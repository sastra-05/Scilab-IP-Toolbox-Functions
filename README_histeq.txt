Function Name:
histeq

Description:
Equalizes the histogram of a grayscale image. It enhances the contrast of images by transforming the values such that the histogram of the output image approximately matches a uniform distribution.

Calling Sequence:
J = histeq(I)
J = histeq(I, N)

Parameters:
I: The input grayscale image, expected to be in double format with values ranging from 0.0 to 1.0.
N: (Optional) The number of histogram bins to use. Defaults to 64 if not specified.
J: (Output) The histogram-equalized output image, same size as I, with values ranging from 0.0 to 1.0.

Test Cases:
// Test Case 1: Standard usage with default bins (N=64)
I = [0.1 0.2 0.3; 0.4 0.5 0.6; 0.7 0.8 0.9];
J = histeq(I)

// Test Case 2: Custom number of bins (N=4)
I = [0.1 0.1 0.2; 0.5 0.6 0.6; 0.8 0.9 0.9];
J = histeq(I, 4)

// Test Case 3: Flat image (all pixels have the same intensity)
I = [0.5 0.5; 0.5 0.5];
J = histeq(I)

// Test Case 4: Binary image edge case
I = [0.0 1.0; 0.0 1.0];
J = histeq(I, 2)

// Test Case 5: 1D array input
I = [0.1, 0.4, 0.5, 0.8, 0.9];
J = histeq(I)