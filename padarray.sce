function B = padarray(A, padsize, padval, direction)
    // Set default arguments to match Octave
    if argn(2) < 4 then
        direction = 'both';
    end
    if argn(2) < 3 then
        padval = 0;
    end
    
    [r, c] = size(A);
    pr = padsize(1);
    
    // Check if padsize has 1 or 2 dimensions
    if length(padsize) > 1 then
        pc = padsize(2);
    else
        pc = padsize(1);
    end
    
    // Numeric padding implementation
    if type(padval) == 1 then // 1 means numeric matrix in Scilab
        if direction == 'both' then
            B = padval * ones(r + 2*pr, c + 2*pc);
            B(pr+1:pr+r, pc+1:pc+c) = A;
        elseif direction == 'pre' then
            B = padval * ones(r + pr, c + pc);
            B(pr+1:pr+r, pc+1:pc+c) = A;
        elseif direction == 'post' then
            B = padval * ones(r + pr, c + pc);
            B(1:r, 1:c) = A;
        else
            error("padarray: Invalid direction.");
        end
    else
        error("padarray: String padding (replicate/symmetric) requires advanced indexing.");
    end
endfunction