% Program to compute alpha_3 as a function of theta_2 and plot

% A vector of values of theta_2 from 0 to 2*pi with a step value of 0.01
t_2 = 0:1:360;
theta_2 = 0:2*pi/360:2*pi;

omega_2 = [1];
alpha_2 = [1];

% Defined as mentioned in tutorial
l_2 = 5;
l_3 = 16;

n = length(theta_2);

alpha_3 = zeros(n);
a_3 = zeros(n);

for i = 1:length(theta_2)
    theta_3 = pi - asin(l_2 * sin(theta_2(i)) / l_3);
    % matrix form
    j = [l_3*sin(theta_3), -1; -l_3*cos(theta_3), 0];
    % jinv = inv(j);
    f = [l_2*sin(theta_2(i)); -l_2*cos(theta_2(i))];

    v_m = j\(omega_2*f);
    omega_3 = v_m(1);

    f2 = [l_2*cos(theta_2(i)); -l_2*sin(theta_2(i))];
    f3 = [l_3*cos(theta_3); l_3*sin(theta_3)];

    a_m = j\(alpha_2*f + (omega_2^2)*f2 - (omega_3^2)*f3);
    alpha_3(i) = a_m(1); a_3(i) = a_m(2);
end

figure;
plot(t_2, alpha_3)

title("\alpha_3 vs \theta_2"); xlim([0, 360]);
xlabel('\theta_2 (deg)'), ylabel('\alpha_3 (rad/s^2)');
grid("on")

figure;
plot(t_2, a_3)
title("a_3 vs \theta_2"); xlim([0, 360]);
xlabel('\theta_2 (deg)'), ylabel('a_3 (unit/s^2)')
grid("on")