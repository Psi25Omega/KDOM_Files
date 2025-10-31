% Program to compute omega_4 as a function of theta_2 and plot

% A vector of values of theta_2 from 0 to 2*pi with a step value of 0.01
t_2 = 0:1:360;
theta_2 = 0:2*pi/360:2*pi;

omega_2 = 1;
alpha_2 = 1;

% Defined as mentioned in tutorial
l1 = 1.5;
l2 = 5;

% By cos rule
l4 = sqrt(l1^2 + l2^2 - 2*l1*l2*cos(theta_2));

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

alpha_4 = zeros(length(theta_2));
a_4 = zeros(length(theta_2));

for i = 1:length(theta_2)
    % Now using sin rule
    t_4 = theta_4(i);

    % matrix form
    j = [l4(i)*sin(t_4), -cos(t_4); -l4(i)*cos(t_4), -sin(t_4)];
    % jinv = inv(j);
    f = [l2*sin(theta_2(i)); -l2*cos(theta_2(i))];

    v_m = j\(omega_2*f);
    w4 = v_m(1); v4 = v_m(2);

    % other matrices
    f_w2_2 = [l2*cos(theta_2(i)); -l2*sin(theta_2(i))];
    f_w4_2 = [l4*cos(t_4); l4*sin(t_4)];
    f_w4_l4 = [sin(t_4); -cos(t_4)];

    % If we think about it, the 2*v4*w4 is the coriolis term
    a_m = j\(alpha_2*f + (omega_2^2)*f_w2_2 - (w4^2)*f_w4_2 - 2*(v4*w4)*f_w4_l4);
    alpha_4(i) = a_m(1); a_4(i) = a_m(2);
end

plot(t_2, alpha_4)

title("\alpha_4 vs \theta_2"); xlim([0, 360]);
xlabel('\theta_2 (deg)'), ylabel('\alpha_4 (rad/s^2)');
grid("on")

% plot(t_2, a_4)
% title("a_{slider} vs \theta_2"); xlim([0, 360]);
% xlabel('\theta_2 (deg)'), ylabel('a_4 (cm/s^2)')
% grid("on")