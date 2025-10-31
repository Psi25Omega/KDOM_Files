% Program to compute theta_3 and s
% as a function of theta_2 and plot

% A vector of values of theta_2 from 0 to 2*pi with a step value of 0.01
t_2 = 0:1:360;
theta_2 = 0:2*pi/360:2*pi;

% Defined as mentioned in tutorial
l1 = 1.5;
l2 = 5;

% By cos rule
l4 = sqrt(l1^2 + l2^2 - 2*l1*l2*cos(theta_2));

figure;
plot(t_2, l4)
xlim([0, 360]); set(gca, "XGrid", "off", "YGrid", "on");
title("l_4 vs \theta_2")
xlabel("\theta_2 (deg)"); ylabel("l_4 (cm)");

theta_4 = zeros(length(theta_2));

for i = 1:180;
    % We'll use loop closure in x-dirn
    theta_4(i) = acos((l2*cos(theta_2(i)) - l1)/l4(i));
end

% Because cos^-1 is from 0 to pi; we get discontinous graph.
% To find true angle we split when discontinuity occurs; which is at pi
for i = 181: length(theta_2);
    theta_4(i) = 2*pi - acos((l2*cos(theta_2(i)) - l1)/l4(i));
end

figure;
plot(t_2, theta_4)
xlim([0, 360]); set(gca, "XGrid", "off", "YGrid", "on");
title("\theta_4 vs \theta_2")
xlabel("\theta_2 (deg)"); ylabel("\theta_4 (deg)");
