N = 20;
n = 0:(N-1);
x = sin((2 * %pi * 2 * n) / N);
X = fft(x);

scf(1); clf;
subplot(2, 1, 1);
plot2d3(n, x); plot(n, x, 'bo');
title("Exercise 5(a): 20-Point Signal x(n) = sin(2\pi \cdot 2n / 20)", "fontsize", 3);
xlabel("n"); ylabel("x(n)"); xgrid();

subplot(2, 1, 2);
plot2d3(n, abs(X)); plot(n, abs(X), 'ro');
title("Exercise 5(b): DFT Magnitude Spectrum |X(k)|", "fontsize", 3);
xlabel("k"); ylabel("|X(k)|"); xgrid();
