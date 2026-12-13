function y = circ_conv_fft(x1, x2)
    X1 = fft(x1);
    X2 = fft(x2);
    y = real(ifft(X1 .* X2));
endfunction

function y = circ_conv_direct(x1, x2)
    N = length(x1);
    y = zeros(1, N);
    for m = 0:(N-1)
        s = 0;
        for n = 0:(N-1)
            idx = modulo(m - n, N);
            if idx < 0 then idx = idx + N; end
            s = s + x1(n + 1) * x2(idx + 1);
        end
        y(m + 1) = s;
    end
endfunction

g = [1, 2, 1, -1];
h = [0, 1/3, -1/3, 1/3];

y_fft = circ_conv_fft(g, h);
y_dir = circ_conv_direct(g, h);

disp("Circular Convolution via FFT:"); disp(y_fft);
disp("Circular Convolution Direct:"); disp(y_dir);
disp("Max absolute difference:"); disp(max(abs(y_fft - y_dir)));

// Vẽ đồ thị so sánh
scf(2); clf;
n = 0:(length(g)-1);
subplot(2, 1, 1);
plot2d3(n, y_fft); plot(n, y_fft, 'bo');
title("Exercise 6: Circular Convolution via FFT", "fontsize", 3);
xlabel("n"); ylabel("y_{fft}(n)"); xgrid();

subplot(2, 1, 2);
plot2d3(n, y_dir); plot(n, y_dir, 'ro');
title("Exercise 6: Circular Convolution Direct", "fontsize", 3);
xlabel("n"); ylabel("y_{direct}(n)"); xgrid();
