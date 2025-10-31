% Program to compute theta_3 and s
% as a function of theta_2 and plot

% A vector of values of theta_2 from 0 to 2*pi with a step value of 0.01
t_2 = 0:1:360;
theta_2 = 0:2*pi/360:2*pi;

% Defined as mentioned in tutorial
l_2 = 5;
l_3 = 16;

% By sin rule l_3/sin(theta_2) = l_2/(sin(pi - theta_3))
theta_3 = pi - asin(l_2 * sin(theta_2) / l_3);

figure;
plot(t_2, theta_3)
xlim([0, 360]); set(gca, "XGrid", "off", "YGrid", "on");
title("\theta_3 vs \theta_2")
xlabel("\theta_2 (deg)"); ylabel("\theta_3 (deg)");

% By dividing into triangles, s can be written as a combination
% of l_2, l_3
s = l_3*cos(pi - theta_3) + l_2*cos(theta_2);

figure;
plot(t_2, s)
xlim([0, 360]); set(gca, "XGrid", "off", "YGrid", "on");
title("s vs \theta_2");
xlabel("\theta_2 (deg)"); ylabel("s (unit)");