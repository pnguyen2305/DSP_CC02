x = rand(1, 126);
g = rand(1, 126);

// Method 1: Direct Linear Convolution (convol in Scilab)
y1 = convol(x, g);

// Method 2: N = 246 < 251 (Aliasing!)
y2 = real(ifft(fft([x, zeros(1, 120)]) .* fft([g, zeros(1, 120)])));

// Method 3: N = 251 (Exact, prime length)
y3 = real(ifft(fft([x, zeros(1, 125)]) .* fft([g, zeros(1, 125)])));

// Method 4: N = 256 = 2^8 (Exact, power of 2 - most efficient)
y4 = real(ifft(fft([x, zeros(1, 130)]) .* fft([g, zeros(1, 130)])));

disp("Error Method 2 vs Method 1 (first 246 samples): " + string(max(abs(y1(1:246) - y2))));
disp("Error Method 3 vs Method 1 (all 251 samples):   " + string(max(abs(y1 - y3))));
disp("Error Method 4 vs Method 1 (first 251 samples): " + string(max(abs(y1 - y4(1:251)))));
