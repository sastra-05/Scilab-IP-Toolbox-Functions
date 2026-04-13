Function Name:
padarray

Description:
Pads an array (or image matrix) with a specified constant numeric value. 

Calling Sequence:
B = padarray(A, padsize)
B = padarray(A, padsize, padval)
B = padarray(A, padsize, padval, direction)

Parameters:
A: The input matrix or image to be padded.
padsize: A scalar or vector specifying the amount of padding to add. If a scalar, it applies to both rows and columns. If a vector [r, c], it pads r rows and c columns.
padval: (Optional) The constant numeric value used for padding. Defaults to 0.
direction: (Optional) String specifying the direction of padding. Valid values are 'both' (default), 'pre' (pad before the first element), and 'post' (pad after the last element).
B: (Output) The padded output matrix.

Test Cases:
// Test Case 1: Default padding (0s, both directions)
A = [1 2; 3 4];
B = padarray(A, [1 1])

// Test Case 2: Custom pad value, both directions
A = [1 2; 3 4];
B = padarray(A, [1 1], 9)

// Test Case 3: Pad only before the first element ('pre')
A = [1 2; 3 4];
B = padarray(A, [1 1], 0, 'pre')

// Test Case 4: Pad only after the last element ('post')
A = [1 2; 3 4];
B = padarray(A, [2 2], 5, 'post')

// Test Case 5: Asymmetric padding sizes (different rows and columns)
A = [1 2; 3 4];
B = padarray(A, [1 2], 7)