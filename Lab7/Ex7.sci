function y = lin_conv_fft(x, h)
    L = length(x);
    M = length(h);
    N = L + M - 1; // Độ dài tối thiểu tránh aliasing
    x_pad = [x, zeros(1, N - L)];
    h_pad = [h, zeros(1, N - M)];
    y = real(ifft(fft(x_pad) .* fft(h_pad)));
endfunction

// Kiểm chứng với 2 tín hiệu có độ dài khác nhau
x = [1, 2, 3, 4, 5];
h = [1, -1, 2];

y_fft = lin_conv_fft(x, h);
y_builtin = convol(x, h);

disp("Linear Convolution via FFT (Zero-padded):"); disp(y_fft);
disp("Linear Convolution via Scilab convol():"); disp(y_builtin);
disp("Max absolute difference:"); disp(max(abs(y_fft - y_builtin)));

// Vẽ đồ thị so sánh
scf(3); clf;
n = 0:(length(y_fft)-1);
subplot(2, 1, 1);
plot2d3(n, y_fft); plot(n, y_fft, 'bo');
title("Exercise 7: Linear Convolution via FFT (Zero-Padding)", "fontsize", 3);
xlabel("n"); ylabel("y_{fft}(n)"); xgrid();

subplot(2, 1, 2);
plot2d3(n, y_builtin); plot(n, y_builtin, 'go');
title("Exercise 7: Linear Convolution via Scilab convol()", "fontsize", 3);
xlabel("n"); ylabel("y_{convol}(n)"); xgrid();
