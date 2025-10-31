% Program to compute omega_3 as a function of theta_2 and plot

t_2 = 0:1:360;
theta_2 = 0:2*pi/360:2*pi;

omega_2 = [1];
alpha_2 = [1];

% Defined as mentioned in tutorial
l_2 = 5;
l_3 = 16;

n = length(theta_2);

theta_3 = pi - asin(l_2 * sin(theta_2) / l_3);
omega_3 = zeros(n);
v_3 = zeros(n);

for i = 1:length(theta_2)
    % matrix form
    j = [l_3*sin(theta_3(i)), -1; -l_3*cos(theta_3(i)), 0];
    % jinv = inv(j);
    f = [l_2*sin(theta_2(i)); -l_2*cos(theta_2(i))];

    v_m = j\(omega_2*f);
    omega_3(i) = v_m(1); v_3(i) = v_m(2);
end

figure;
plot(t_2, omega_3)

title("\omega_3 vs \theta_2"); xlim([0, 360]);
xlabel('\theta_2 (deg)'), ylabel('\omega_3 (rad/s)');
grid("on")

figure;
plot(t_2, v_3)
title("v_3 vs \theta_2"); xlim([0, 360]);
xlabel('\theta_2 (deg)'), ylabel('v_3 (unit/s)')
grid("on")