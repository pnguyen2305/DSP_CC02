function ph = safe_phase(Z)
    re = real(Z);
    im = imag(Z);
    re(abs(re) < 1e-10) = 0;
    im(abs(im) < 1e-10) = 0;
    ph = atan(im, re);
endfunction

k41 = -6:6;
A = 1;
c41 = (2 * A) ./ (%pi * (1 - 4 * (k41.^2)));
P41 = abs(c41).^2;
scf(11); clf;
plot2d3(k41, P41); plot(k41, P41, 'ro');
title("Problem 4.1(c): Power Spectral Density |c_k|^2 (A = 1)", "fontsize", 3);
xlabel("Harmonic index k (F = k/\tau)"); ylabel("|c_k|^2"); xgrid();

F = linspace(-3, 3, 1000);
a = 1;
Xa_42a = A ./ (a + %i * 2 * %pi * F);
Xa_42b = (2 * a * A) ./ (a^2 + (2 * %pi * F).^2);
scf(12); clf;
subplot(2, 2, 1); plot(F, abs(Xa_42a), 'b', 'LineWidth', 2);
title("4.2(a) |X_a(F)| (A=1, a=1)"); xlabel("F"); xgrid();
subplot(2, 2, 2); plot(F, safe_phase(Xa_42a), 'r', 'LineWidth', 2);
title("4.2(a) Phase \angle X_a(F)"); xlabel("F"); xgrid();
subplot(2, 2, 3); plot(F, abs(Xa_42b), 'b', 'LineWidth', 2);
title("4.2(b) |X_a(F)| (A=1, a=1)"); xlabel("F"); xgrid();
subplot(2, 2, 4); plot(F, safe_phase(Xa_42b), 'r', 'LineWidth', 2);
title("4.2(b) Phase \angle X_a(F)"); xlabel("F"); xgrid();

tau = 1;
F43 = linspace(-4, 4, 1000);
arg = %pi * F43 * tau;
Xa_43 = tau * ones(F43);
nz = find(abs(arg) > 1e-10);
Xa_43(nz) = tau * (sin(arg(nz)) ./ arg(nz)).^2;
scf(13); clf;
subplot(2, 1, 1); plot(F43, abs(Xa_43), 'b', 'LineWidth', 2);
title("Problem 4.3(a): Magnitude Spectrum |X_a(F)| (\tau = 1)", "fontsize", 3);
xlabel("F"); ylabel("|X_a(F)|"); xgrid();
subplot(2, 1, 2); plot(F43, zeros(F43), 'r', 'LineWidth', 2);
title("Problem 4.3(a): Phase Spectrum \angle X_a(F)", "fontsize", 3);
xlabel("F"); ylabel("Phase (rad)"); xgrid();

n44 = -6:6;
x44_period = [3, 2, 1, 0, 1, 2];
x44_plot = x44_period(modulo(n44 + 12, 6) + 1);
k44 = 0:5;
c44 = [3/2, 2/3, 0, 1/6, 0, 2/3];
scf(14); clf;
subplot(3, 1, 1); plot2d3(n44, x44_plot); plot(n44, x44_plot, 'bo');
title("Problem 4.4(a): Periodic Signal x(n)"); xlabel("n"); xgrid();
subplot(3, 1, 2); plot2d3(k44, abs(c44)); plot(k44, abs(c44), 'ro');
title("Magnitude Spectrum |c_k|"); xlabel("k"); xgrid();
subplot(3, 1, 3); plot2d3(k44, zeros(k44)); plot(k44, zeros(k44), 'mo');
title("Phase Spectrum \angle c_k"); xlabel("k"); xgrid();

k45 = 0:7;
P45 = [4, 1, 1/4, 1/16, 0, 1/16, 1/4, 1];
scf(15); clf;
plot2d3(k45, P45); plot(k45, P45, 'ro');
title("Problem 4.5(a): Power Density Spectrum |c_k|^2 (N = 8)", "fontsize", 3);
xlabel("k"); ylabel("|c_k|^2"); xgrid();

w = linspace(-%pi, %pi, 1000);
X49a = zeros(w);
for m = 0:5
    X49a = X49a + exp(-%i * w * m);
end
X49f = zeros(w);
for m = -4:4
    X49f = X49f + (2 - 0.5 * m) * exp(-%i * w * m);
end
X49g = -2 * %i * (sin(w) + 2 * sin(2 * w));

scf(16); clf;
subplot(3, 2, 1); plot(w, abs(X49a), 'b'); title("4.9(a) |X(\omega)|"); xgrid();
subplot(3, 2, 2); plot(w, safe_phase(X49a), 'r'); title("4.9(a) \angle X(\omega)"); xgrid();
subplot(3, 2, 3); plot(w, abs(X49f), 'b'); title("4.9(f) |X(\omega)|"); xgrid();
subplot(3, 2, 4); plot(w, safe_phase(X49f), 'r'); title("4.9(f) \angle X(\omega)"); xgrid();
subplot(3, 2, 5); plot(w, abs(X49g), 'b'); title("4.9(g) |X(\omega)|"); xgrid();
subplot(3, 2, 6); plot(w, safe_phase(X49g), 'r'); title("4.9(g) \angle X(\omega)"); xgrid();

n411 = -5:3;
y411_re = [0.5, 0, 1, 2, 1, 0, 0.5, 0, 0];
y411_im = [0, 0, -0.5, 0, 2, 0, -2, 0, 0.5];
scf(17); clf;
subplot(2, 1, 1); plot2d3(n411, y411_re); plot(n411, y411_re, 'bo');
title("Problem 4.11: Real Part Re\{y(n)\}", "fontsize", 3); xlabel("n"); xgrid();
subplot(2, 1, 2); plot2d3(n411, y411_im); plot(n411, y411_im, 'ro');
title("Problem 4.11: Imaginary Part Im\{y(n)\}", "fontsize", 3); xlabel("n"); xgrid();
