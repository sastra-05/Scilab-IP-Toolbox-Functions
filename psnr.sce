function [PEAKSNR, SNR] = psnr(A, REF, PEAK)
    // Check if the input sizes match
    if size(A) <> size(REF) then
        error("psnr: A and REF must be of same size");
    end
    
    // Convert to double for calculation
    A = double(A);
    REF = double(REF);
    
    // Set default PEAK value if not provided
    if argn(2) < 3 then
        if max(REF) > 1 then
            PEAK = 255; // Assuming 8-bit image
        else
            PEAK = 1;   // Assuming normalized double image
        end
    end
    
    // Calculate Mean Squared Error (MSE)
    mse_val = mean((A - REF).^2);
    
    // Handle perfectly matching images
    if mse_val == 0 then
        PEAKSNR = %inf;
        SNR = %inf;
        return;
    end
    
    // Calculate Peak Signal-to-Noise Ratio
    PEAKSNR = 10 * log10((PEAK^2) / mse_val);
    
    // Calculate Signal-to-Noise Ratio if requested
    if argn(1) > 1 then
        SNR = 10 * log10(mean(REF.^2) / mse_val);
    end
endfunction