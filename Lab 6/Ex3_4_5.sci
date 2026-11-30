function ph = safe_phase(Z)
    re = real(Z);
    im = imag(Z);
    re(abs(re) < 1e-10) = 0;
    im(abs(im) < 1e-10) = 0;
    ph = atan(im, re);
endfunction

w = linspace(-%pi, %pi, 1000);

X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
scf(1); clf;
subplot(2, 1, 1);
plot(w, abs(X1), 'b', 'LineWidth', 2);
title("Exercise 3(a): Amplitude Spectrum |X_1(\omega)| of x_1(n) = 0.1^n u(n)", "fontsize", 3);
xlabel("\omega (rad/sample)"); ylabel("|X_1(\omega)|"); xgrid();

subplot(2, 1, 2);
plot(w, safe_phase(X1), 'r', 'LineWidth', 2);
title("Exercise 3(a): Phase Spectrum \angle X_1(\omega)", "fontsize", 3);
xlabel("\omega (rad/sample)"); ylabel("Phase (rad)"); xgrid();

X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);
scf(2); clf;
subplot(2, 1, 1);
plot(w, abs(X2), 'b', 'LineWidth', 2);
title("Exercise 3(b): Amplitude Spectrum |X_2(\omega)|", "fontsize", 3);
xlabel("\omega (rad/sample)"); ylabel("|X_2(\omega)|"); xgrid();

subplot(2, 1, 2);
plot(w, safe_phase(X2), 'r', 'LineWidth', 2);
title("Exercise 3(b): Phase Spectrum \angle X_2(\omega)", "fontsize", 3);
xlabel("\omega (rad/sample)"); ylabel("Phase (rad)"); xgrid();

H4 = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));
scf(3); clf;
subplot(2, 1, 1);
plot(w, abs(H4), 'b', 'LineWidth', 2);
title("Exercise 4: Amplitude Spectrum |H(\omega)|", "fontsize", 3);
xlabel("\omega (rad/sample)"); ylabel("|H(\omega)|"); xgrid();

subplot(2, 1, 2);
plot(w, safe_phase(H4), 'r', 'LineWidth', 2);
title("Exercise 4: Phase Spectrum \angle H(\omega)", "fontsize", 3);
xlabel("\omega (rad/sample)"); ylabel("Phase (rad)"); xgrid();

H5 = 1 + exp(-%i * w);
X5 = 1 ./ (1 - 0.5 * exp(-%i * w));
Y5 = H5 .* X5;
scf(4); clf;
subplot(2, 1, 1);
plot(w, abs(Y5), 'b', 'LineWidth', 2);
title("Exercise 5: Output Amplitude Spectrum |Y(\omega)|", "fontsize", 3);
xlabel("\omega (rad/sample)"); ylabel("|Y(\omega)|"); xgrid();

subplot(2, 1, 2);
plot(w, safe_phase(Y5), 'r', 'LineWidth', 2);
title("Exercise 5: Output Phase Spectrum \angle Y(\omega)", "fontsize", 3);
xlabel("\omega (rad/sample)"); ylabel("Phase (rad)"); xgrid();
