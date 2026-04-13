function J = histeq(I, N)
    // Check input arguments; default bins to 64 per Octave documentation
    if argn(2) < 2 then
        N = 64; 
    end
    
    // Store original dimensions
    [rows, cols] = size(I);
    
    // Convert to double and flatten array for processing
    I_double = double(I(:));
    
    // Define N bins between 0.0 and 1.0
    edges = linspace(0, 1, N + 1);
    
    // Distribute pixels into bins and get counts (occ)
    [ind, occ] = dsearch(I_double, edges);
    
    // Calculate Cumulative Distribution Function (CDF)
    cdf_vals = cumsum(occ);
    
    // Normalize CDF to range [0.0, 1.0]
    total_pixels = rows * cols;
    cdf_min = min(cdf_vals(cdf_vals > 0)); 
    
    // Compute equalization mapping
    h_v = (cdf_vals - cdf_min) / (total_pixels - cdf_min);
    h_v = max(0, min(1, h_v)); // Clamp to strict [0, 1] bounds
    
    // Initialize flat output array
    J_flat = zeros(I_double);
    
    // Map original pixels to equalized values based on bin index
    valid = find(ind > 0 & ind <= N);
    J_flat(valid) = h_v(ind(valid));
    
    // Handle upper boundary condition (exactly 1.0)
    edge_max = find(ind == N + 1);
    J_flat(edge_max) = 1.0;
    
    // Reshape back to original matrix dimensions
    J = matrix(J_flat, rows, cols);
endfunction